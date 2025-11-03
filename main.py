#!/usr/bin/env python3
import sys
import os
from pathlib import Path
from PySide6.QtCore import QUrl
from PySide6.QtGui import QGuiApplication
from PySide6.QtQml import QQmlApplicationEngine


def main():
    app = QGuiApplication(sys.argv)
    app.setOrganizationName("ContractManagement")
    app.setApplicationName("Contract History")
    
    engine = QQmlApplicationEngine()
    
    # Add import paths
    qml_dir = Path(__file__).parent / "qml"
    engine.addImportPath(str(qml_dir))
    
    # Load the main QML file
    qml_file = qml_dir / "pages" / "ContractHistoryPage.qml"
    engine.load(QUrl.fromLocalFile(str(qml_file)))
    
    if not engine.rootObjects():
        print("Error: Failed to load QML file")
        return -1
    
    return app.exec()


if __name__ == "__main__":
    sys.exit(main())
