module.exports = (srv) => {
  const { SalesOrderItem0082 } = cds.entities;

  /**
   * @Before(event = { "CREATE", "UPDATE" }, entity = "SalesOrderItem0082")
   */
  srv.before(['CREATE', 'UPDATE'], 'SalesOrderItem0082', (req) => {
    const { salesOrderItem0082ID } = req.data;

    if (!salesOrderItem0082ID) {
      req.error(400, 'The salesOrderItem0082ID field is required.');
    }
  });
};
