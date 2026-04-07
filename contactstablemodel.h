#ifndef CONTACTSTABLEMODEL_H
#define CONTACTSTABLEMODEL_H

#include <QAbstractTableModel>
#include <QQmlEngine>

class ContactsTableModel : public QAbstractTableModel
{
    Q_OBJECT
    QML_ELEMENT
public:
    enum ContactsRoles {
        FirstName = 0,
        LastName ,
        Age,
        PhoneNumber
    };

    ContactsTableModel();
    int rowCount (const QModelIndex &parent) const;
    int columnCount (const QModelIndex &parent) const;
    QVariant data(const QModelIndex &index , int role) const;

private :
    QStringList firstNames;
    QStringList lastNames;
    QList<int> ages;
    QStringList phoneNumbers;
    int columnNumber = 4;
};

#endif // CONTACTSTABLEMODEL_H
