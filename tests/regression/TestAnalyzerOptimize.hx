package regression;

import haxe.Exception;
import sqlite.SQLite;
import utest.Assert;
import utest.Test;

/**
 * With `-D analyzer-optimize` (used by release builds), the analyzer didn't count `RawPointer.addressOf(x)`
 * as a write to `x`. It folded `rawStatement == null` in `prepare()` to true, so every `prepare()` threw
 * "No SQL statement to prepare", and dropped the checks that reject a second statement.
 *
 * This test only fails in a build with `-D analyzer-optimize`, as `test-hxcpp-*.hxml` and the plain CI job use.
 */
class TestAnalyzerOptimize extends Test
{
  function testPrepareSucceeds()
  {
    var db = SQLite.open(":memory:");
    var stmt = db.prepare("SELECT 1 AS one");
    var row:Dynamic = stmt.executeQuery().next();
    Assert.equals(1, row.one);
    stmt.close();
    db.close();
  }

  function testSecondStatementRejected()
  {
    var db = SQLite.open(":memory:");
    try
    {
      db.prepare("SELECT 1; SELECT 2").close();
      Assert.fail("prepare did not throw");
    }
    catch (e:Exception)
    {
      Assert.stringContains("Only one statement", e.message);
    }
    db.close();
  }
}
