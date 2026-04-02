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

    // QAbstractItemModel interface
public:
    int rowCount(const QModelIndex &parent) const;
    QVariant data(const QModelIndex &index, int role) const;
    QHash<int, QByteArray> roleNames() const;
};

#endif // CONTACTSLISTMODEL_H
