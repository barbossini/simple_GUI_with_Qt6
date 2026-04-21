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
        LastName,
        Age,
        PhoneNumber
    };

    ContactsTableModel();
    int rowCount (const QModelIndex &parent) const;
    int columnCount (const QModelIndex &parent) const;
    QVariant data(const QModelIndex &index , int role) const;
    bool setData(const QModelIndex &index, const QVariant &value, int role);
    Qt::ItemFlags flags(const QModelIndex &index) const;
    Q_INVOKABLE bool insertRows(int row, int count, const QModelIndex &parent);
    Q_INVOKABLE bool moveRows(const QModelIndex &sourceParent, int sourceRow, int count, const QModelIndex &destinationParent, int destinationChild);
    Q_INVOKABLE bool removeRows(int row, int count, const QModelIndex &parent);
    Q_INVOKABLE bool removeColumns(int column, int count, const QModelIndex &parent);
    Q_INVOKABLE bool clearModel();
private :
    QStringList firstNames;
    QStringList lastNames;
    QList<int> ages;
    QStringList phoneNumbers;
    int columnNumber = 4;
};

#endif // CONTACTSTABLEMODEL_H
