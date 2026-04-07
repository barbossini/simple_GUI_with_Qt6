#ifndef CONTACTSLISTMODEL_H
#define CONTACTSLISTMODEL_H

#include <QAbstractListModel>
#include <QQmlEngine>

class ContactsListModel : public QAbstractListModel
{
    Q_OBJECT
    QML_ELEMENT
public:
    ContactsListModel();

    // QAbstractItemModel interface
public:
    enum ContactsRoles {
        FirstName = 0,
        LastName,
        Age,
        PhoneNumber
    };
    Q_ENUM(ContactsRoles)

private :
    QStringList firstNames;
    QStringList lastNames;
    QList<int> ages;
    QStringList phoneNumbers;

public:
    int rowCount(const QModelIndex &parent) const;
    QVariant data(const QModelIndex &index, int role) const;
    QHash<int, QByteArray> roleNames() const;
    Qt::ItemFlags flags(const QModelIndex &index) const;
    Q_INVOKABLE bool setData(const QModelIndex &index, const QVariant &value, int role = Qt::EditRole);
    Q_INVOKABLE bool insertRows(int row, int count, const QModelIndex &parent);
    Q_INVOKABLE bool removeRows(int row, int count, const QModelIndex &parent);
    Q_INVOKABLE bool moveRows(const QModelIndex &sourceParent, int sourceRow, int count, const QModelIndex &destinationParent, int destinationChild);
};

#endif // CONTACTSLISTMODEL_H
