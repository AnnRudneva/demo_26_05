from partner_code import Main
from PyQt6.QtWidgets import QApplication
import sys
app = QApplication(sys.argv)
s = Main()
s.show()
sys.exit(app.exec())