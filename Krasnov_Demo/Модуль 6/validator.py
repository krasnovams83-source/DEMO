import tkinter as tk
from tkinter import messagebox, ttk
import requests
import re
from docx import Document


class ValidationApp:
    def __init__(self, root):
        self.root = root
        self.root.title("Валидатор ФИО")
        self.root.geometry("600x400")

        tk.Label(root, text="ФИО клиента:", font=("Arial", 12)).pack(pady=10)
        self.fio_var = tk.StringVar()
        self.fio_entry = tk.Entry(root, textvariable=self.fio_var, width=60, font=("Arial", 12))
        self.fio_entry.pack(pady=5)

        self.get_btn = tk.Button(root, text="Получить данные", command=self.get_data, bg="lightblue")
        self.get_btn.pack(pady=10)

        self.test_btn = tk.Button(root, text="Отправить результат теста", command=self.run_validation, bg="lightgreen")
        self.test_btn.pack(pady=10)

        tk.Label(root, text="Результат проверки:", font=("Arial", 12)).pack(pady=10)
        self.result_var = tk.StringVar()
        self.result_entry = tk.Entry(root, textvariable=self.result_var, width=60, font=("Arial", 12), state="readonly")
        self.result_entry.pack(pady=5)

        self.tree = ttk.Treeview(root, columns=("Действие", "Ожидаемый результат", "Результат"), show="headings",
                                 height=5)
        self.tree.heading("Действие", text="Действие")
        self.tree.heading("Ожидаемый результат", text="Ожидаемый результат")
        self.tree.heading("Результат", text="Результат")
        self.tree.pack(pady=10, fill=tk.BOTH, expand=True)

        self.test_cases = [
            {"Действие": "Проверка на запрещённые символы (цифры, знаки препинания кроме пробела и точки)",
             "Ожидаемый результат": "ФИО не содержит запрещённых символов"},
            {"Действие": "Проверка длины ФИО (не менее 5 символов)",
             "Ожидаемый результат": "ФИО содержит минимум 5 символов"}
        ]
        for tc in self.test_cases:
            self.tree.insert("", "end", values=(tc["Действие"], tc["Ожидаемый результат"], ""))

        self.last_fio = ""

    def get_data(self):
        """Запрос к эмулятору"""
        url = "http://localhost:4444/TransferSimulator/fullName"
        try:
            response = requests.get(url, timeout=5)
            if response.status_code == 200:
                data = response.json()
                fio = data.get("value", "")
                self.fio_var.set(fio)
                self.last_fio = fio
                self.result_var.set("")
                messagebox.showinfo("Успех", "Данные получены")
            elif response.status_code == 500:
                messagebox.showerror("Ошибка", "Внутренняя ошибка сервера (500). Обратитесь к главному эксперту.")
            else:
                messagebox.showerror("Ошибка", f"Неизвестный код ответа: {response.status_code}")
        except requests.exceptions.ConnectionError:
            messagebox.showerror("Ошибка",
                                 "Не удалось подключиться к эмулятору. Проверьте, запущен ли TransferSimulator.exe")
        except Exception as e:
            messagebox.showerror("Ошибка", f"Произошла ошибка: {str(e)}")

    def validate_fio(self, fio):
        results = []

        allowed_pattern = r'^[а-яА-ЯёЁa-zA-Z\s\.\-]+$'
        if re.match(allowed_pattern, fio):
            results.append(True)
        else:
            results.append(False)

        clean_len = len(fio.replace(" ", ""))
        if clean_len >= 5:
            results.append(True)
        else:
            results.append(False)

        return results

    def run_validation(self):
        fio = self.fio_var.get().strip()
        if not fio:
            messagebox.showwarning("Предупреждение", "Сначала получите данные (кнопка 'Получить данные')")
            return

        results = self.validate_fio(fio)
        all_passed = all(results)

        if all_passed:
            self.result_var.set("✅ Валидация пройдена")
        else:
            self.result_var.set("❌ Валидация не пройдена")

        for i, passed in enumerate(results):
            status = "Пройдено" if passed else "Не пройдено"
            self.tree.item(self.tree.get_children()[i], values=(
                self.test_cases[i]["Действие"],
                self.test_cases[i]["Ожидаемый результат"],
                status
            ))

        self.save_to_docx(fio, results)

    def save_to_docx(self, fio, results):
        doc = Document()
        doc.add_heading("Тест-кейсы валидации ФИО", level=1)
        doc.add_paragraph(f"Проверяемые данные: {fio}")

        table = doc.add_table(rows=1, cols=3)
        table.style = 'Light Grid Accent 1'
        hdr = table.rows[0].cells
        hdr[0].text = "Действие"
        hdr[1].text = "Ожидаемый результат"
        hdr[2].text = "Результат"

        for i, tc in enumerate(self.test_cases):
            row_cells = table.add_row().cells
            row_cells[0].text = tc["Действие"]
            row_cells[1].text = tc["Ожидаемый результат"]
            row_cells[2].text = "Пройдено" if results[i] else "Не пройдено"

        doc.save("ТестКейс.docx")
        messagebox.showinfo("Сохранено", "Результаты сохранены в ТестКейс.docx")


if __name__ == "__main__":
    root = tk.Tk()
    app = ValidationApp(root)
    root.mainloop()