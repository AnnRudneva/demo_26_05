from addform import  Ui_AddForm
from PyQt6.QtWidgets import QMainWindow,QMessageBox
from db_work import get_partner_types,get_type_id,add_partner
class AddForm(Ui_AddForm,QMainWindow):
    def __init__(self):
        super().__init__()
        self.setupUi(self)
        self.pushButton_exit.clicked.connect(self.exit)
        self.pushButton_add.clicked.connect(self.add_partner)
        types_i= get_partner_types()
        for i in types_i:
            self.comboBox.addItem(i[0])

    def exit(self):
        from partner_code import Main
        self.m = Main()
        self.close()
        self.m.show()

    def add_partner(self):
        try:
            name = self.lineEdit_name.text()
            type = get_type_id(self.comboBox.currentText())[0][0]
            address = self.lineEdit_address.text()
            director = self.lineEdit_director.text()
            phone = self.lineEdit_phone.text()
            email = self.lineEdit_phone.text()
            rating = self.lineEdit_rating.text()
            if int(rating) <= 0:
                QMessageBox.warning(self, 'Ошибка', 'Рейтинг должен быть неотрицательным целым числом')
            else:
                add_partner(name,type,rating,address,director,phone,email)
                QMessageBox.information(self,'Успешная операция','Партнёр добавлен!')
        except Exception as e:
            QMessageBox.critical(self,'Ошибка','Ошибка добавления')

