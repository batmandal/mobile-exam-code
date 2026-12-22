const createUsersTable = '''
CREATE TABLE users(
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  phone TEXT NOT NULL UNIQUE,
  role TEXT NOT NULL CHECK (role IN ('customer', 'admin')),
  password_hash TEXT NOT NULL,
  password_salt TEXT NOT NULL
)''';

const createParcelsTable = '''
CREATE TABLE parcels(
  id TEXT PRIMARY KEY,
  owner_id TEXT NOT NULL REFERENCES users(id),
  track_code TEXT NOT NULL UNIQUE,
  description TEXT NOT NULL,
  status TEXT NOT NULL,
  created_at TEXT NOT NULL,
  weight_grams INTEGER CHECK (weight_grams > 0 AND weight_grams <= 1000000),
  price INTEGER
)''';

const createStatusHistoryTable = '''
CREATE TABLE status_history(
  parcel_id TEXT NOT NULL REFERENCES parcels(id) ON DELETE CASCADE,
  status TEXT NOT NULL,
  changed_at TEXT NOT NULL,
  PRIMARY KEY (parcel_id, status)
)''';

const createParcelOwnerIndex =
    'CREATE INDEX parcels_owner_index ON parcels(owner_id)';
