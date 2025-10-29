module.exports = (srv) => {
  /**
   * @Before(event = "CREATE", entity = "SalesOrderHeader0082")
   * @Before(event = "UPDATE", entity = "SalesOrderHeader0082")
   */
  srv.before(['CREATE', 'UPDATE'], 'SalesOrderHeader0082', async (req) => {
    const { salesOrderHeader0082ID, Email } = req.data;

    if (!salesOrderHeader0082ID) {
      req.error(400, 'Sales Order Header ID is required.');
    }

    if (!Email) {
      req.error(400, 'Email is required.');
    }
  });
};
