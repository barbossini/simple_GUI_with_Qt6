#include "contactslistmodel.h"

ContactsListModel::ContactsListModel() {
    firstNames = {"John", "Jane", "George", "Lily", "Sarah", "Bob",
                  "Julia", "Jose", "Joe"};
    lastNames = {"Doe", "Doe", "Doe", "Doe", "Smith", "Smith",
                 "Smith", "Wolf", "Wolf"};
    ages = {49, 48, 12, 10, 14, 45, 51, 38, 35};
    phoneNumbers = {"111-111-1111", "222-222-2222", "333-333-3333", "444-444-4444",
                    "555-555-5555", "666-666-6666", "777-777-7777", "888-888-8888", "999-999-9999"};

}

int ContactsListModel::rowCount(const QModelIndex &parent) const
{
    if (parent.isValid())
        return 0;

    return firstNames.count();
}

QVariant ContactsListModel::data(const QModelIndex &index, int role) const
{
    if (!checkIndex(index, CheckIndexOption::IndexIsValid))
        return QVariant();

    if (!index.isValid())
        return QVariant();

    int row = index.row();

    switch (role) {
    case FirstName:
        return firstNames[row];
    case LastName:
        return lastNames[row];
    case Age:
        return ages[row];
    case PhoneNumber:
        return phoneNumbers[row];
    }

    return QVariant();
}

QHash<int, QByteArray> ContactsListModel::roleNames() const
{
    QHash<int, QByteArray> mapping {
        {ContactsRoles::FirstName, "firstName"},
        {ContactsRoles::LastName, "lastName"},
        {ContactsRoles::Age, "age"},
        {ContactsRoles::PhoneNumber, "phoneNumber"}
    };
    return mapping;
}

Qt::ItemFlags ContactsListModel::flags(const QModelIndex &index) const
{
    return QAbstractListModel::flags(index) | Qt::ItemIsEditable;
}

bool ContactsListModel::setData(const QModelIndex &index, const QVariant &value, int role)
{
    if(role != Qt::EditRole || value.toString().isEmpty())
        return false;
    const int row = index.row();

    QStringList contact = value.toString().split(",");
    firstNames[row] = contact[0];
    lastNames[row] = contact[1];
    ages[row] = contact[2].toInt();
    phoneNumbers[row] = contact[3];

    emit dataChanged(index,index);
    return true;
}


/*
 *
 * For inserting rows, the insertRows()(opens in a new tab) function must be
 * overridden. Then inside this function, the beginInsertRow()(opens in a new tab)
 * function must be called right before modifying the model, passing it the index,
 * the first position of insertion, and the last position of insertion. If we
 * only want to insert a single row, the first and last insertion positions
 * should be the same. Once the model data has been modified the endInsertRows()
 * (opens in a new tab) function should be called. These functions ensure that
 * the view is aware of the index changes that are occurring and can therefore
 * apply any updates and animations needed to display the changes to the user.
 * Removing rows works the same as inserting rows except it uses removeRows()
 * (opens in a new tab), beginRemoveRows()(opens in a new tab), and
 * endRemoveRows()(opens in a new tab). Below shows an example of overriding
 * the insertRows() function for a contacts application C++ model.
 *
 */
bool ContactsListModel::insertRows(int row, int count, const QModelIndex &parent)
{
    beginInsertRows(QModelIndex(), row, row+count-1);
    firstNames.insert(row,"");
    lastNames.insert(row,"");
    ages.insert(row,0);
    phoneNumbers.insert(row,"");
    endInsertRows();
    return true;
}

bool ContactsListModel::removeRows(int row, int count, const QModelIndex &parent)
{
    beginRemoveRows(QModelIndex(),row,row+count-1);
    endRemoveRows();
    return true;
}

/*
 *
 * Moving rows is slightly more complicated but functions on the same principle.
 * First the moveRows()(opens in a new tab) function must be overridden. Then,
 * in the moveRows() function the beginMoveRows()(opens in a new tab) function
 * must be called right before modifying the data providing it with the initial
 * index, first and last row to move, destination index, and the destination row.
 * If the first and last row to move are the same, only a single row will be moved.
 * Then the model can be modified as needed, and finally the endMoveRows()(opens
 * in a new tab) function must be called. Like inserting and removing rows,
 * these functions will ensure that the view is aware of the changes made to the
 * model and will update the view using any animations defined in the view.
 * Below shows an example of overriding the moveRows() function for a contacts
 * application.
 *
*/

bool ContactsListModel::moveRows(const QModelIndex &sourceParent, int sourceRow,
                                 int count, const QModelIndex &destinationParent, int destinationRow)
{
    int newDestination = destinationRow;
    if (sourceRow < destinationRow) {
        newDestination++;
    }

    beginMoveRows(sourceParent, sourceRow, sourceRow,
                  destinationParent, newDestination);
    firstNames.move(sourceRow, destinationRow);
    lastNames.move(sourceRow, destinationRow);
    ages.move(sourceRow, destinationRow);
    phoneNumbers.move(sourceRow, destinationRow);
    endMoveRows();

    return true;
}
