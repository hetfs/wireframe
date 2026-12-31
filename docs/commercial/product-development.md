
# Product Development

## Creating, delivering and sustaining software products

### 1. Purpose

This document defines how engineering capabilities can be applied to create, deliver and sustain software products that solve real problems.

It establishes the commercial principles for product development without prescribing a technical architecture or implementation methodology.

Product development is the operational counterpart to the Products pathway in [Economic Outcomes](economic-outcomes.md). It does not duplicate the demand evidence covered by [Customer Validation](customer-validation.md), the client engagement principles in [Service Delivery](service-delivery.md), or the organisational requirements in [Business Development](business-development.md).

### 2. Scope and principles

This document covers products developed for customers, users or organisations where the product is the primary commercial offering. It does not cover bespoke client delivery, which is governed by [Service Delivery](service-delivery.md), or internal tooling that is not offered commercially.

Product development is governed by six principles:

- **Problem before technology:** Products address identifiable problems experienced by specific users or organisations.
- **Smallest useful product:** The initial product demonstrates the proposed value without sacrificing reliability or safety.
- **Usable outcome:** The product must be usable by its intended audience, not merely a working prototype.
- **Evidence-guided improvement:** Product changes are prioritised by evidence, not by feature accumulation.
- **Sustainability:** The product must generate sufficient value to justify its development and operating costs.
- **Responsible practice:** Security, privacy, licensing and data protection obligations are addressed before release, not after.

### 3. Product development principles

#### 3.1 Problem-driven development

**Purpose:** Products should address identifiable problems experienced by specific users or organisations.

Product ideas should be evaluated against:

- The problem being addressed.
- The intended users or customers.
- The value of solving the problem.
- Existing alternatives and competing solutions.
- The willingness and ability of customers to pay.

Product development should not begin with technology alone. A technically interesting implementation without a validated problem is not a product opportunity.

The evidence required to establish a genuine problem is defined in [Customer Validation](customer-validation.md). Where evidence is not yet available, product development should not proceed beyond the smallest possible experiment.

#### 3.2 Minimum viable product

**Purpose:** Build the smallest useful product that can demonstrate the proposed value.

An initial product should:

- Address a clearly defined problem.
- Deliver its primary user benefit.
- Be usable by its intended audience.
- Include appropriate security and reliability.
- Provide a basis for collecting user feedback.

An MVP is a focused product, not an excuse to release unreliable or unsafe software. The scope may be reduced; the standard of care should not be.

#### 3.3 Product delivery

**Purpose:** Prepare the product for actual use by its intended customers.

Consider:

- User experience and accessibility.
- Deployment and availability.
- Data protection and security.
- Documentation and onboarding.
- Support and maintenance.
- Pricing and delivery arrangements.

The product must provide a usable outcome, not merely a working prototype. Delivery includes the operational readiness required for customers to use the product without disproportionate support burden.

#### 3.4 Product improvement

**Purpose:** Use customer feedback, usage evidence and operational performance to guide product development.

Improvements should prioritise:

- Unresolved customer problems.
- Product reliability and security.
- Usability and accessibility.
- Performance and scalability.
- Maintenance costs.
- Opportunities for additional value.

Avoid adding features without evidence that they improve the product. Feature accumulation without evidence is a common cause of maintenance burden without corresponding customer value.

### 4. Product commercial models

A product may generate revenue through different commercial models.

| Model | Description | Appropriate when |
|---|---|---|
| Subscription | Recurring payment for continued access. | Customers derive ongoing value and the product requires ongoing operation or maintenance. |
| Licensing | Payment for permission to use software under defined terms. | The product is deployed on customer infrastructure and does not require ongoing hosting. |
| Usage-based | Payment based on consumption or activity. | Usage varies significantly between customers and correlates with the value delivered. |
| Perpetual purchase | One-time payment for a defined software entitlement. | The product is stable, self-contained and does not require ongoing updates for continued use. |
| Freemium | Basic functionality is available without payment, with paid upgrades or services. | The product can demonstrate value to a broad audience before purchase. |
| Enterprise agreement | Commercial terms negotiated for organisational use. | Customers require custom terms, volume pricing or organisational deployment. |

The appropriate model depends on customer needs, product value, operating costs and the target market. A model that does not align revenue with the cost of delivery tends to create unsustainable obligations.

### 5. Product sustainability

A commercially viable product must remain useful and sustainable after its initial release.

Consider:

- Hosting and infrastructure costs.
- Development and maintenance capacity.
- Customer acquisition and support costs.
- Security updates and operational reliability.
- Revenue consistency and cash flow.
- Legal, licensing and data protection obligations.

Revenue alone does not establish product viability. The product must generate sufficient value to justify its development and operating costs. A product that consumes more cash than it generates, without a credible path to sustainability, is not viable regardless of user interest.

### 6. Product development standards

Product development should demonstrate the following standards. The evidence column indicates what would make the standard observable.

| Standard | Meaning | Illustrative evidence |
|---|---|---|
| Problem validation | The problem is supported by customer evidence before significant investment. | Validation record using the [Customer Validation](customer-validation.md) evidence ladder. |
| Defined scope | The initial product addresses a bounded problem. | Written product scope with explicit exclusions. |
| Usable outcome | The product is usable by its intended audience. | Documentation, onboarding materials, user feedback. |
| Security and privacy | Security and data protection obligations are addressed. | Security review, data handling policy, access controls. |
| Evidence-guided improvement | Changes are prioritised by evidence. | Decision records linking changes to feedback or usage data. |
| Sustainable operation | Revenue and costs are understood and managed. | Financial model and periodic cost review. |

The evidence examples are illustrative. Specific evidence requirements should be defined by the product and its commercial model.

### 7. Common product risks

The following risks recur across product development activities. They are listed to support planning rather than to imply that every product will encounter them.

| Risk | Typical cause | Mitigation |
|---|---|---|
| Building before validating | Technology enthusiasm without customer evidence. | Complete problem validation before significant investment. |
| Feature accumulation | Adding features without evidence of value. | Prioritise by evidence; remove features without demonstrated use. |
| Unclear MVP scope | Attempting to deliver too much at first release. | Define the primary user benefit and exclude everything else from the MVP. |
| Operational cost surprise | Underestimating hosting, support or maintenance costs. | Model ongoing costs before release; revisit after initial use. |
| Security afterthought | Security and privacy deferred until after launch. | Address security and data protection during design, not after. |
| Pricing mismatch | Price below the cost of ongoing delivery. | Review pricing against delivery cost; adjust before scaling. |
| Support burden exceeding capacity | Product requires more support than the model can sustain. | Define support boundaries and self-service documentation before launch. |
| Premature scaling | Investment in growth before product-market fit. | Growth decisions gated by validated demand and sustainable operating capacity. |

### 8. Records and evidence

Product development should produce a record that supports both operational accountability and subsequent commercial readiness assessment.

A reasonable product record includes:

- Problem definition and validation evidence.
- Product scope and MVP definition.
- Commercial model and pricing rationale.
- Security and data protection decisions.
- Release documentation and deployment instructions.
- Customer feedback and usage evidence.
- Financial model and periodic cost review.

This record supports assessment of the capabilities described in [Commercial Readiness](commercial-readiness.md) and the evidence standards described in [Economic Outcomes](economic-outcomes.md).

### 9. Relationship to other documents

- [Commercial Development](README.md): Commercial framework and pathway overview.
- [Economic Outcomes](economic-outcomes.md): The four economic pathways, including Products.
- [Customer Validation](customer-validation.md): Identification and validation of customer problems and demand.
- [Service Delivery](service-delivery.md): Delivery of engineering services, which may support product implementation or integration.
- [Business Development](business-development.md): Formation and development of engineering businesses.
- [Commercial Readiness](commercial-readiness.md): Capabilities required to pursue and sustain commercial opportunities.
- [Technical Specialisations](../specialisations/README.md): Technical domains supporting advanced engineering capabilities.
- [Foundation Pathway](../../module-00/index.md): Foundation competencies and progression.
- [Foundation Assessment](../../module-00/assessment.md): Foundation assessment criteria.
- [Core Curriculum](../../COURSE.md): Technical programme requirements.
- [Laboratory Specification](../../LABORATORY.md): Technical environments and verification.

### 10. Scope limitations

This document does not:

- Prescribe a technical architecture, technology stack or implementation methodology.
- Establish product design, usability or accessibility standards.
- Provide legal, tax, accounting or regulatory advice.
- Guarantee that following the principles produces a commercially viable product.
- Guarantee income, adoption or customer satisfaction.
- Replace the technical or professional frameworks.

Product decisions with legal, regulatory or liability implications should be reviewed with appropriately qualified professional advice.

### 11. Guiding principle

Build products around validated problems, deliver meaningful value and improve them through evidence.

A successful product is not defined by the amount of software developed. It is defined by its usefulness, adoption, reliability and commercial sustainability.
