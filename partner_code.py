from partner import Ui_MainForm
from PyQt6.QtWidgets import QMainWindow,QListWidgetItem,QMessageBox
from db_work import get_partners,delete
from PyQt6.QtCore import Qt
class Main(Ui_MainForm,QMainWindow):
    def __init__(self):
        super().__init__()
        self.setupUi(self)
        self.pushButton_add.clicked.connect(self.open_addform)
        self.listWidget.doubleClicked.connect(self.open_alterform)
        self.pushButton_history.clicked.connect(self.open_history)
        self.pushButton_delete.clicked.connect(self.delete_partner)
        partners = get_partners()
        for i in partners:#расчёт скидки
            if i[6] < 10000:
                s = 0
            elif i[6] < 50000:
                s =5
            elif i[6] < 300000:
                s = 10
            else:
                s = 15
            list_i = QListWidgetItem(f"{i[1]} {i[2]}      Cкидка:{s}%\n{i[3]}\n{i[4]}\nРейтинг:{i[5]}\n")
            list_i.setData(Qt.ItemDataRole.UserRole,i[0])
            self.listWidget.addItem(list_i)
    def open_addform(self):
        from addform_code import AddForm
        self.a = AddForm()
        self.close()
        self.a.show()

    def open_alterform(self):
        from alterfrom_code import AlterForm
        id = self.listWidget.currentItem().data(Qt.ItemDataRole.UserRole)
        self.a = AlterForm(id)
        self.close()
        self.a.show()

    def open_history(self):
        from historyfrom_code import History
        id = self.listWidget.currentItem().data(Qt.ItemDataRole.UserRole)
        self.a = History(id)
        self.close()
        self.a.show()
    def delete_partner(self):
        #подтверждение ужаления
        reply = QMessageBox.question(self, 'Подтверждение удаления',
                                     "Вы уверены, что хотите удалить этот элемент?",
                                     QMessageBox.StandardButton.Yes | QMessageBox.StandardButton.No)
        if reply == QMessageBox.StandardButton.Yes:
            id = self.listWidget.currentItem().data(Qt.ItemDataRole.UserRole)
            delete(id)
            QMessageBox.information(self,'Успешная операция','Партнёр удалён')
            self.listWidget.clear()
            partners = get_partners()
            for i in partners:
                if i[6] < 10000:
                    s = 0
                elif i[6] < 50000:
                    s = 5
                elif i[6] < 300000:
                    s = 10
                else:
                    s = 15
                list_i = QListWidgetItem(f"{i[1]} {i[2]}      Cкидка:{s}%\n{i[3]}\n{i[4]}\nРейтинг:{i[5]}\n")
                list_i.setData(Qt.ItemDataRole.UserRole, i[0])
                self.listWidget.addItem(list_i)


