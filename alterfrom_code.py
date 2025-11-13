from alterform import Ui_AlterForm
from PyQt6.QtWidgets import QMainWindow,QMessageBox
from db_work import get_type_id,get_partner_data,get_partner_types,update_partner

class AlterForm(Ui_AlterForm,QMainWindow):
    def __init__(self,id):
        super().__init__()
        self.setupUi(self)
        self.id = id
        types_i = get_partner_types()
        for i in types_i:
            self.comboBox.addItem(i[0])
        i = get_partner_data(self.id)[0]
        self.comboBox.setCurrentText(i[0])
        self.lineEdit_name.setText(i[1])
        self.lineEdit_phone.setText(i[3])
        self.lineEdit_rating.setText(str(i[4]))
        self.lineEdit_address.setText(i[6])
        self.lineEdit_director.setText(i[2])
        self.lineEdit_email.setText(i[5])
        self.pushButton_exit.clicked.connect(self.exit)
        self.pushButton_add.clicked.connect(self.add_partner)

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
            if int(rating) <= 0:#проверка рейтинга
                QMessageBox.warning(self, 'Ошибка', 'Рейтинг должен быть неотрицательным целым числом')
            else:
                update_partner(self.id,name,type,rating,address,director,phone,email)
                QMessageBox.information(self,'Успешная операция','Партнёр изменён!')
        except Exception as e:
            QMessageBox.critical(self,'Ошибка','Ошибка редактирования')