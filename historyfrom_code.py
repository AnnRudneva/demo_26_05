from historyform import Ui_HistoryForm
from PyQt6.QtWidgets import QMainWindow
from db_work import get_orders
class History(QMainWindow,Ui_HistoryForm):
    def __init__(self,id):
        super().__init__()
        self.setupUi(self)
        self.id = id
        self.pushButton_exit.clicked.connect(self.exit)
        orders = get_orders(self.id)
        for i in orders:#вывод истории
            self.listWidget.addItem(f"Название:{i[0]}   Цена:{str(i[1])}   Дата:{i[2].strftime("%d.%m.%Y")}\n")

    def exit(self):
        from partner_code import Main
        self.m = Main()
        self.close()
        self.m.show()