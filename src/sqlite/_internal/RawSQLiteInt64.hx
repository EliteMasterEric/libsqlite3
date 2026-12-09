package sqlite._internal;

/**
 * The native `sqlite3_int64`, for out-parameters such as the size from `sqlite3_serialize`.
 * `cpp.Int64` is `long` on 64-bit Linux, and its pointer doesn't convert to `sqlite3_int64*` (`long long*`).
 */
@:include("sqlite3.h")
@:native("sqlite3_int64")
@:structAccess
@:stackOnly
@:unreflective
extern class RawSQLiteInt64
{
}
