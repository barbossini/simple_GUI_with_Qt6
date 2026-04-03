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

};

#endif // CONTACTSLISTMODEL_H
