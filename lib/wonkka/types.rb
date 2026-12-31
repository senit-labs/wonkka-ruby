# frozen_string_literal: true

# Generated from the API contract by sdks/generators/ruby.ts. Do not edit:
# change the contract and run the SDK test with -u.

module Wonkka
  # The shape of every Hash the API sends or takes, by its name. Nothing
  # here runs: answers are plain Hashes with string keys, and each module
  # only documents the keys of one.
  module Types
    # - `"id"` [String]
    # - `"external_id"` [String, nil]
    # - `"name"` [String, nil]
    # - `"phone"` [String, nil]
    module AccessCheckCustomer; end

    # The door's answer for one person, at one moment.
    #
    # - `"id"` [String] Send it as `access_check_id` to register the check-in.
    # - `"object"` [String] (`"access_check"`)
    # - `"location_id"` [String]
    # - `"allowed"` [Boolean] Whether the door opens for them now.
    # - `"reason_code"` [String] (`"membership_current"` | `"no_subscription"` | `"access_not_included"` | `"membership_not_started"` | `"expired_membership"` | `"benefit_exhausted"` | `"record_required"` | `"inactive_subscription"` | `"customer_not_found"` | `"ambiguous_document"`) Why. `membership_current` lets them in. `no_subscription`: not a member. `access_not_included`: their plan does not cover visits. `membership_not_started`: it starts later. `expired_membership`: the paid period ended, even while the plan's days to pay still run. `benefit_exhausted`: no visits left. `record_required`: the business asks for a record (a medical clearance, for example) they have not given or that expired. `inactive_subscription`: `past_due`, paused, cancelled, or held by a payment dispute. `customer_not_found`: nobody with that document or code. `ambiguous_document`: several customers share the document, so nobody is named.
    # - `"customer"` [Hash, nil] ({AccessCheckCustomer}) Who it is. Null when nobody was found.
    # - `"membership"` [Hash, nil] ({Membership}) The membership that decided it. Null when the customer has none.
    # - `"checked_at"` [String] A moment in UTC, in ISO 8601.
    module AccessCheck; end

    # - `"document"` [String] (may be left out) The document number the person shows.
    # - `"access_code"` [String] (may be left out) The member's access code, as Wonkka gave it to them.
    # - `"customer_id"` [String] (may be left out) The customer's `id`, or `ext:` followed by your `external_id`, when your system already knows who it is.
    module AccessCheckCreate; end

    # - `"id"` [String]
    # - `"name"` [String]
    # - `"country"` [String] ISO 3166-1 alpha-2 country the business sells in.
    # - `"currency"` [String] ISO 4217 currency of every price in the workspace.
    # - `"timezone"` [String]
    # - `"logo_url"` [String, nil] The business's logo. Null when it has none.
    # - `"site_url"` [String, nil] The business's public site, where its customers see what it sells: on its own domain when it has one, else on Wonkka's. Null until the business publishes it.
    module AccountWorkspace; end

    # - `"id"` [String]
    # - `"name"` [String]
    # - `"scopes"` [Array<String>] (each `"locations:read"` | `"products:read"` | `"products:write"` | `"customers:read"` | `"customers:write"` | `"customers.notes:read"` | `"customers.notes:write"` | `"records:read"` | `"records:write"` | `"conversations:read"` | `"conversations:write"` | `"messages:read"` | `"surveys:read"` | `"assistant.knowledge:read"` | `"assistant.knowledge:write"` | `"orders:read"` | `"orders:write"` | `"bookings:read"` | `"bookings:write"` | `"services:write"` | `"classes:read"` | `"classes:write"` | `"memberships:read"` | `"memberships:write"` | `"work_orders:read"` | `"work_orders:write"` | `"dining:read"` | `"dining:write"` | `"access:read"` | `"access:write"` | `"payments:read"` | `"payments:write"` | `"refunds:write"` | `"invoices:read"` | `"events:read"` | `"webhooks:read"` | `"webhooks:write"`)
    # - `"location_id"` [String, nil] The only location the key reaches, or null when it reaches all.
    module AccountApiKey; end

    # The workspace and the API key behind a request.
    #
    # - `"object"` [String] (`"account"`)
    # - `"environment"` [String] (`"live"` | `"test"`) `test` for a `wk_test_` key: the sandbox, where no money moves and no real customer is written to. `live` for a `wk_live_` key.
    # - `"workspace"` [Hash] ({AccountWorkspace})
    # - `"modules"` [Array<String>] (each `"reservations"` | `"rentals"` | `"classes"` | `"memberships"` | `"access"` | `"commerce"` | `"counter"` | `"dining"` | `"work_orders"` | `"records"` | `"payments"` | `"staff"` | `"resources"` | `"analytics"` | `"advanced_catalog"` | `"satisfaction_surveys"` | `"automatic_printing"` | `"electronic_invoicing"`) What the workspace has switched on in the locations the key reaches. An endpoint of a module that is off answers with its `*.not_enabled` error.
    # - `"api_key"` [Hash] ({AccountApiKey})
    module Account; end

    # - `"id"` [String]
    # - `"external_id"` [String, nil]
    # - `"name"` [String, nil]
    # - `"phone"` [String, nil]
    module AssetCustomer; end

    # - `"id"` [String]
    # - `"name"` [String]
    module AssetKind; end

    # - `"every_months"` [Integer] (may be left out)
    # - `"every_reading"` [Integer] (may be left out) Needs `every_months` too.
    module AssetMaintenance; end

    # Something a customer brings to the business, with its history of work orders.
    #
    # - `"id"` [String]
    # - `"object"` [String] (`"asset"`)
    # - `"location_id"` [String]
    # - `"customer"` [Hash] ({AssetCustomer})
    # - `"kind"` [Hash] ({AssetKind})
    # - `"title"` [String] How it reads, built from its kind's title fields.
    # - `"values"` [Object] Its values, by the `id` of each field of its kind.
    # - `"notes"` [String, nil]
    # - `"maintenance"` [Hash, nil] ({AssetMaintenance} | {AssetMaintenance})
    # - `"last_reading"` [Integer, nil] The reading at its last visit.
    # - `"last_service_at"` [String, nil] When its last work order was delivered.
    # - `"next_maintenance_at"` [String, nil] When its next maintenance is due. Null when no rule applies.
    # - `"created_at"` [String] A moment in UTC, in ISO 8601.
    # - `"updated_at"` [String] A moment in UTC, in ISO 8601.
    module Asset; end

    # - `"every_months"` [Integer] (may be left out)
    # - `"every_reading"` [Integer] (may be left out) Needs `every_months` too.
    module AssetCreateMaintenance; end

    # - `"location_id"` [String] (may be left out) The location it is for. Required only when the workspace has several locations and the API key is not limited to one.
    # - `"customer_id"` [String] Whose it is: the customer's `id`, or `ext:` followed by your `external_id`.
    # - `"kind_id"` [String]
    # - `"values"` [Object] Its values, by the `id` of each field of its kind. Fields the kind does not have are left out.
    # - `"notes"` [String, nil] (may be left out)
    # - `"maintenance"` [Hash, nil] ({AssetCreateMaintenance} | {AssetCreateMaintenance}; may be left out)
    module AssetCreate; end

    # - `"object"` [String] (`"list"`)
    # - `"data"` [Array<Hash>] (each {AssetKind})
    # - `"next_cursor"` [String, nil] Send it as `cursor` to read the next page. Null on the last page.
    module AssetKindList; end

    # - `"object"` [String] (`"list"`)
    # - `"data"` [Array<Hash>] (each {Asset})
    # - `"next_cursor"` [String, nil] Send it as `cursor` to read the next page. Null on the last page.
    module AssetList; end

    # - `"every_months"` [Integer] (may be left out)
    # - `"every_reading"` [Integer] (may be left out) Needs `every_months` too.
    module AssetUpdateMaintenance; end

    # - `"kind_id"` [String] (may be left out) Another kind for it. Left out: the one it has.
    # - `"values"` [Object] Its values, by the `id` of each field of its kind. Fields the kind does not have are left out.
    # - `"notes"` [String, nil] (may be left out) Left out: as it is. Null clears it.
    # - `"maintenance"` [Hash, nil] ({AssetUpdateMaintenance} | {AssetUpdateMaintenance}; may be left out)
    module AssetUpdate; end

    # - `"id"` [String]
    # - `"question"` [String]
    # - `"answer"` [String]
    module AssistantKnowledgeFaqsItem; end

    # What a location's assistant knows about the business beyond its catalog and agenda: its policies and frequent questions. An answer left empty is one the business did not write.
    #
    # - `"object"` [String] (`"assistant_knowledge"`)
    # - `"location_id"` [String]
    # - `"business_description"` [String] What the business is and does, in its own words.
    # - `"cancellation_policy"` [String] What happens when a customer cancels or does not come.
    # - `"returns_policy"` [String] How returns and exchanges of products work.
    # - `"arrival_instructions"` [String] How to get there and what to bring.
    # - `"alternate_contact"` [String] Where else the business can be reached.
    # - `"business_hours"` [String] The opening hours as the business tells them, beside the ones it set in Wonkka.
    # - `"escalation_rules"` [String] When the assistant should leave the conversation to a person.
    # - `"product_choice"` [String] How the business picks a product the customer did not name exactly.
    # - `"faqs"` [Array<Hash>] (each {AssistantKnowledgeFaqsItem}) The questions customers ask most, each answered.
    # - `"handoff_topics"` [Array<String>] (each `"discount_request"` | `"refund_or_return"` | `"payment_problem"` | `"large_order"` | `"custom_quote"` | `"health_question"` | `"job_or_supplier"`) Topics the assistant always passes to a person instead of answering, from a closed list. `discount_request`: the customer asks for a discount or a better price. `refund_or_return`: a refund, a return or an exchange. `payment_problem`: a payment that failed, was charged twice or did not arrive. `large_order`: buying wholesale or a large quantity. `custom_quote`: a quote for an event, a group or something not in the catalog. `health_question`: a health or medical question, or whether a treatment suits them. `job_or_supplier`: working at the business, selling to it or offering a partnership.
    module AssistantKnowledge; end

    # - `"question"` [String]
    # - `"answer"` [String]
    module AssistantKnowledgeWriteFaqsItem; end

    # - `"business_description"` [String] (may be left out) What the business is and does, in its own words.
    # - `"cancellation_policy"` [String] (may be left out) What happens when a customer cancels or does not come.
    # - `"returns_policy"` [String] (may be left out) How returns and exchanges of products work.
    # - `"arrival_instructions"` [String] (may be left out) How to get there and what to bring.
    # - `"alternate_contact"` [String] (may be left out) Where else the business can be reached.
    # - `"business_hours"` [String] (may be left out) The opening hours as the business tells them, beside the ones it set in Wonkka.
    # - `"escalation_rules"` [String] (may be left out) When the assistant should leave the conversation to a person.
    # - `"product_choice"` [String] (may be left out) How the business picks a product the customer did not name exactly.
    # - `"faqs"` [Array<Hash>] (each {AssistantKnowledgeWriteFaqsItem}; may be left out) The whole list of frequent questions: it replaces the one there was.
    # - `"handoff_topics"` [Array<String>] (each `"discount_request"` | `"refund_or_return"` | `"payment_problem"` | `"large_order"` | `"custom_quote"` | `"health_question"` | `"job_or_supplier"`; may be left out) Topics the assistant always passes to a person instead of answering, from a closed list. `discount_request`: the customer asks for a discount or a better price. `refund_or_return`: a refund, a return or an exchange. `payment_problem`: a payment that failed, was charged twice or did not arrive. `large_order`: buying wholesale or a large quantity. `custom_quote`: a quote for an event, a group or something not in the catalog. `health_question`: a health or medical question, or whether a treatment suits them. `job_or_supplier`: working at the business, selling to it or offering a partnership. The list replaces the one there was; send it empty to pass none.
    module AssistantKnowledgeWrite; end

    # - `"starts_at"` [String] A moment in UTC, in ISO 8601.
    # - `"ends_at"` [String] A moment in UTC, in ISO 8601.
    # - `"professional_ids"` [Array<String>] Who is free at that time, for a service that needs a professional; empty otherwise.
    # - `"resource_ids"` [Array<String>] The units free at that time, for a service booked by unit; empty otherwise.
    module AvailabilitySlotsItem; end

    # - `"stay_units"` [Integer] How many periods: what `POST /bookings` takes as `stay_units`.
    # - `"ends_at"` [String] A moment in UTC, in ISO 8601.
    # - `"price"` [Hash] ({Money})
    module AvailabilityRentalStartsItemLengthsItem; end

    # - `"date"` [String] The date it can start on, in the location's time zone.
    # - `"starts_at"` [String] When it is handed over that day: what `POST /bookings` takes as `starts_at`.
    # - `"lengths"` [Array<Hash>] (each {AvailabilityRentalStartsItemLengthsItem}) Each length it can be rented for from that date, with its list price for all of it. It may skip one: one night can be taken or end on a closed day while two are fine.
    module AvailabilityRentalStartsItem; end

    # The times a service can still be booked, on one day or over a few.
    #
    # - `"object"` [String] (`"availability"`)
    # - `"service_id"` [String]
    # - `"date"` [String] The day read, or the first one of a range.
    # - `"date_to"` [String] The last day read: the same as `date` when one day was asked for.
    # - `"timezone"` [String] The location's time zone, which `date` is read in.
    # - `"slots"` [Array<Hash>] (each {AvailabilitySlotsItem})
    # - `"stay_unit"` [String, nil] (`"day"` | `"night"` | `"week"` | `"half_month"` | `"month"`) For a rental by dates, the period `rental_starts` counts and prices: the one asked for, or the rental's own. What `POST /bookings` takes as `stay_unit`. Null for a service booked by the hour.
    # - `"rental_starts"` [Array<Hash>, nil] (each {AvailabilityRentalStartsItem}) For a rental by dates (the service's `rental_terms`), the dates it can start on; its `slots` are empty. Lengths go up to 30 unless its minimum or the `stay_units` asked for is longer. Null for a service booked by the hour.
    module Availability; end

    # - `"id"` [String]
    # - `"name"` [String]
    module BlockProfessional; end

    # - `"id"` [String]
    # - `"name"` [String]
    module BlockResource; end

    # A stretch of time the agenda takes no bookings in: a closure of the location, or time off of a professional or a unit.
    #
    # - `"id"` [String]
    # - `"object"` [String] (`"block"`)
    # - `"location_id"` [String]
    # - `"scope"` [String] (`"location"` | `"professional"` | `"resource"`) What it closes: the whole location, one professional's agenda or one unit.
    # - `"professional"` [Hash, nil] ({BlockProfessional})
    # - `"resource"` [Hash, nil] ({BlockResource})
    # - `"starts_at"` [String] A moment in UTC, in ISO 8601.
    # - `"ends_at"` [String] A moment in UTC, in ISO 8601.
    # - `"reason"` [String, nil] Why, as the customers who ask for that time are told.
    # - `"created_at"` [String] A moment in UTC, in ISO 8601.
    # - `"updated_at"` [String] A moment in UTC, in ISO 8601.
    module Block; end

    # - `"starts_at"` [String] When it starts, in ISO 8601.
    # - `"ends_at"` [String] When it ends, in ISO 8601: after `starts_at`, in the future and at most a year later.
    # - `"professional_id"` [String] (may be left out) Only this professional's agenda. Left out with `resource_id`, the whole location closes.
    # - `"resource_id"` [String] (may be left out) Only this unit. Not together with `professional_id`.
    # - `"reason"` [String] (may be left out) Why, as the customers who ask for that time are told.
    # - `"makeups"` [Boolean] (may be left out) Whether the classes it takes off the agenda are left for their members with a fixed slot to make up another day. `false` for the business's own holidays, when nobody gets a class back.
    module BlockCreate; end

    # - `"id"` [String]
    # - `"object"` [String] (`"block"`)
    # - `"deleted"` [Boolean]
    module BlockDeleted; end

    # - `"object"` [String] (`"list"`)
    # - `"data"` [Array<Hash>] (each {Block})
    # - `"next_cursor"` [String, nil] Send it as `cursor` to read the next page. Null on the last page.
    module BlockList; end

    # - `"id"` [String]
    # - `"name"` [String]
    module BookingService; end

    # - `"id"` [String]
    # - `"name"` [String]
    module BookingProfessional; end

    # - `"id"` [String]
    # - `"name"` [String]
    module BookingResource; end

    # - `"id"` [String]
    # - `"external_id"` [String, nil]
    # - `"name"` [String, nil]
    # - `"phone"` [String, nil]
    module BookingCustomer; end

    # - `"address"` [String]
    # - `"details"` [String, nil] How to find or enter it: the floor, the doorbell.
    # - `"latitude"` [Float, nil]
    # - `"longitude"` [Float, nil]
    module BookingVisit; end

    # A time a customer reserved.
    #
    # - `"id"` [String]
    # - `"object"` [String] (`"booking"`)
    # - `"reference"` [String] The booking's number, as the business and the customer read it.
    # - `"external_id"` [String, nil] Your own id for it, when your system created it through the API.
    # - `"location_id"` [String]
    # - `"status"` [String] (`"pending_payment"` | `"confirmed"` | `"completed"` | `"canceled"` | `"expired"`) `pending_payment` holds the time while the customer pays; `confirmed` is booked; `completed` already happened; `canceled` and `expired` freed the time.
    # - `"kind"` [String] (`"appointment"` | `"rental"`) An appointment with the business, or something it rents out.
    # - `"service"` [Hash] ({BookingService})
    # - `"professional"` [Hash, nil] ({BookingProfessional}) Who attends it, when the service has someone.
    # - `"resource"` [Hash, nil] ({BookingResource}) The unit it takes (a court, a room), when the service is booked by unit.
    # - `"starts_at"` [String] A moment in UTC, in ISO 8601.
    # - `"ends_at"` [String] A moment in UTC, in ISO 8601.
    # - `"stay_unit"` [String, nil] (`"day"` | `"night"` | `"week"` | `"half_month"` | `"month"`) What a rental by dates was booked in; null for any other booking.
    # - `"stay_units"` [Integer, nil] How many periods it was booked for; null for any other booking.
    # - `"customer"` [Hash, nil] ({BookingCustomer})
    # - `"attendee_name"` [String, nil] Who comes, when it is not the customer who booked.
    # - `"visit"` [Hash, nil] ({BookingVisit}) Where the business goes, for a service it gives at the customer's address. Null when the customer comes to the business.
    # - `"attendance"` [String, nil] (`"attended"` | `"no_show"`) Whether the customer came, as the team marked it once the time started. Null while nobody said: it is not a no-show by default.
    # - `"customer_confirmed_at"` [String, nil] When the customer confirmed they are coming, from a reminder. Null until they do, and again when the booking moves to another time.
    # - `"deposit"` [Hash, nil] ({Money}) What the business asks ahead to hold the time, when it asks for a deposit; null when it asks for nothing or for the full price.
    # - `"calendar_url"` [String, nil] A public page of the booking, with the links that add it to the customer's calendar.
    # - `"total"` [Hash] ({Money})
    # - `"paid"` [Hash] ({Money}) What the business collected and still keeps, online or by hand: everything collected less `refunded`.
    # - `"refunded"` [Hash] ({Money}) What was given back to the customer, of what they had paid.
    # - `"balance"` [Hash] ({Money}) What is still owed: `total` less everything collected, which is `paid` plus `refunded`, and never below 0. A refund does not reopen the debt: paid in full and then refunded in full, it reads `paid` 0, `refunded` the total and `balance` 0.
    # - `"source"` [String] (`"whatsapp"` | `"dashboard"` | `"import"` | `"api"` | `"system"`)
    # - `"created_at"` [String] A moment in UTC, in ISO 8601.
    # - `"updated_at"` [String] A moment in UTC, in ISO 8601.
    # - `"canceled_at"` [String, nil]
    module Booking; end

    # - `"attendance"` [String] (`"attended"` | `"no_show"` | `"clear"`) `attended`: the customer came. `no_show`: they did not. `clear`: takes the mark back, and the booking's `attendance` reads null again.
    module BookingAttendance; end

    # - `"reason"` [String] Why it is cancelled. The customer reads it.
    # - `"notify_customer"` [Boolean] (may be left out) Whether the customer is told on WhatsApp. Left out, they are.
    module BookingCancel; end

    # Where the business goes. Required when the service's `place` is `customer`, and not read for any other. The zones the business serves bind only what customers book on their own, so check them before booking.
    #
    # - `"address"` [String]
    # - `"details"` [String] (may be left out) How to find or enter it: the floor, the doorbell.
    # - `"latitude"` [Float] (may be left out)
    # - `"longitude"` [Float] (may be left out)
    module BookingCreateVisit; end

    # - `"external_id"` [String] (may be left out) Your own id for the booking. Sending the same one again creates nothing new and answers with the booking already made, so a retry is safe. An id another kind of record holds, or a record outside the key's location, is refused with `request.invalid` on `external_id`; so is the same id sent for a different customer by a key without `bookings:read`.
    # - `"customer_id"` [String] Who books: the customer's `id`, or `ext:` followed by your `external_id`. Create the customer first with `PUT /customers/{id}`.
    # - `"attendee_name"` [String] (may be left out) Who comes, when it is not the customer who books, such as their son. The team sees the name on the booking, and the records the business asks for are that person's. The confirmation and the payment stay the customer's.
    # - `"service_id"` [String]
    # - `"visit"` [Hash] ({BookingCreateVisit}; may be left out) Where the business goes. Required when the service's `place` is `customer`, and not read for any other. The zones the business serves bind only what customers book on their own, so check them before booking.
    # - `"starts_at"` [String] When it starts, in ISO 8601. For a rental by dates, any time of the date it starts on, in the location's time zone: its hours are the rental's own.
    # - `"ends_at"` [String] (may be left out) When it ends. Left out, the service's own duration decides. Not read when `stay_units` is sent. For a rental by dates, any time of the date it ends on: without `stay_unit`, the booking takes the cheapest of the periods it is sold by that goes exactly from one date to the other.
    # - `"stay_units"` [Integer] (may be left out) How many periods of `stay_unit`, for a rental by dates (the service's `rental_terms`). Left out, they are counted from `starts_at` to `ends_at` and, without an end, it is the fewest the rental takes. Sent for anything else, the booking is refused.
    # - `"stay_unit"` [String] (`"day"` | `"night"` | `"week"` | `"half_month"` | `"month"`; may be left out) Which of the periods the rental is sold by: the `unit` of its `rental_terms` or of one in `other_rates`, at that one's price. Left out, it is the rental's own `unit`, or the cheapest that fits when only `ends_at` is sent. Any other, or one sent for a service not rented by dates, is refused.
    # - `"professional_id"` [String] (may be left out) Who attends it. Required when the service needs a professional.
    # - `"resource_id"` [String] (may be left out) The unit it takes, for a service booked by unit. Left out, the first free one is given.
    # - `"discount_code"` [String] (may be left out) A discount code of the business. One that does not exist or no longer applies refuses the booking.
    # - `"payment_method"` [String] (`"online"` | `"online_transfer"` | `"bank_transfer"`; may be left out) How the customer pays ahead, one of the service's `payment_methods`. A booking with something to pay ahead (the service's `prepayment`, or the deposit the business asks of a customer who missed or moved bookings) then waits as `pending_payment`, and the customer gets the payment request on WhatsApp; one with nothing to pay ahead is confirmed, at that way's price. Left out, the customer pays at the place and the booking is confirmed, but only when nothing has to be paid ahead: a booking that has to be is refused with `booking.rejected`, so leaving this out never skips a prepayment. Where the location takes no payment ahead (the service's `payment_methods` is empty), such a booking is made as `pending_payment` and waits for its payment, which `GET /payments` lists, to be confirmed with `POST /payments/{id}/confirm`.
    # - `"override_rules"` [Boolean] (may be left out) For a system the team operates, such as the front desk's: `true` books as the team would in the panel. The minimum notice, the booking window and the records the business requires before booking, which bind only what customers book on their own, are not applied; the deposit asked of a customer who missed or moved bookings is not asked; and `payment_method` can be left out of a booking whose service has a `prepayment`: the customer pays at the place, and the booking waits as `pending_payment` until its payment, which `GET /payments` lists, is confirmed with `POST /payments/{id}/confirm`, as when the team picks paying at the place. The panel has no way to confirm such a booking unpaid, so neither does this. Left out, `false`.
    module BookingCreate; end

    # - `"index"` [Integer] The position of the booking in `items`, from 0.
    # - `"detail"` [String] Why it was not made, in the workspace's language.
    module BookingGroupRejectedItem; end

    # Several bookings made in one request.
    #
    # - `"object"` [String] (`"booking_group"`)
    # - `"bookings"` [Array<Hash>] (each {Booking}) The bookings made, in the order they were sent.
    # - `"rejected"` [Array<Hash>] (each {BookingGroupRejectedItem}) The bookings that were not made while others of the group were: one that lost its time to someone else just then, or that a rule checked only when it is made refused (its discount code, its payment ahead). The answer is still a 200. Empty almost always.
    module BookingGroup; end

    # - `"items"` [Array<Hash>] (each {BookingCreate}) The bookings to make, each as `POST /bookings` takes it, for one customer or several.
    module BookingGroupCreate; end

    # - `"object"` [String] (`"list"`)
    # - `"data"` [Array<Hash>] (each {Booking})
    # - `"next_cursor"` [String, nil] Send it as `cursor` to read the next page. Null on the last page.
    module BookingList; end

    # What was collected. Left out, it is everything the booking still owes.
    #
    # - `"amount"` [Integer]
    # - `"currency"` [String]
    module BookingPaymentAmount; end

    # - `"method"` [String] (`"cash"` | `"bank_transfer"` | `"card"` | `"other"`) How the customer paid.
    # - `"amount"` [Hash] ({BookingPaymentAmount}; may be left out) What was collected. Left out, it is everything the booking still owes.
    # - `"external_id"` [String] (may be left out) Your id for the payment. Sending the same one again records nothing new, so a retry is safe.
    # - `"note"` [String] (may be left out)
    # - `"notify_customer"` [Boolean] (may be left out) Whether the customer gets the receipt on WhatsApp. Left out, the business's own rule decides.
    module BookingPayment; end

    # - `"starts_at"` [String] A moment in UTC, in ISO 8601.
    # - `"status"` [String] (`"booked"` | `"unavailable"`) `booked` carries its `booking`; `unavailable` was not booked, and `detail` says why.
    # - `"booking"` [Hash, nil] ({Booking})
    # - `"detail"` [String, nil]
    module BookingRepeatDatesItem; end

    # A booking repeated on other dates, date by date.
    #
    # - `"object"` [String] (`"booking_repeat"`)
    # - `"booking_id"` [String] The booking repeated.
    # - `"dates"` [Array<Hash>] (each {BookingRepeatDatesItem}) Each date asked for, in order.
    module BookingRepeat; end

    # - `"every"` [String] (`"week"` | `"two_weeks"` | `"month"`; may be left out) For a series: how often it comes back after the booking, always at the same local time. `week` and `two_weeks` keep its weekday; `month` its day of the month, or the last one of a shorter month. Send it with `count`, or send `starts_at` instead.
    # - `"count"` [Integer] (may be left out) With `every`: how many bookings to add, the one that is repeated aside. Dates that already passed are skipped, so an old booking repeats from the next date on.
    # - `"starts_at"` [Array<String>] (may be left out) To book it again at times of your choice, in ISO 8601: one to duplicate the booking, several for dates with no fixed interval. Send it instead of `every` and `count`.
    # - `"professional_id"` [String] (may be left out) Who attends the copies. Left out, the same person.
    # - `"resource_id"` [String] (may be left out) The unit the copies take. Left out, the same one when the customer chooses the unit of that service, or the first free one when they do not.
    # - `"override_rules"` [Boolean] (may be left out) For a system the team operates: `true` books as the team would in the panel, as in `POST /bookings`. The minimum notice, the booking window and the records the business requires are not applied. Left out, `false`.
    # - `"skip_unavailable"` [Boolean] (may be left out) What to do with a date that cannot be booked. Left out or `false`, none is booked and the error's `issues` say which dates and why; `true` books the others and marks that one `unavailable`.
    # - `"payment_method"` [String] (`"online"` | `"online_transfer"` | `"bank_transfer"`; may be left out) How the customer pays each copy ahead, as in `POST /bookings`: each one with something to pay ahead waits as `pending_payment` with a payment request of its own.
    # - `"external_id"` [String] (may be left out) Your own id for the repetition. Each booking gets it as its `external_id`, followed by `:` and its local start (`SERIE-12:2026-12-08T12:00`), so sending the same dates again answers with the bookings already made.
    module BookingRepeatCreate; end

    # - `"starts_at"` [String] A moment in UTC, in ISO 8601.
    # - `"ends_at"` [String] A moment in UTC, in ISO 8601.
    # - `"available"` [Boolean] Whether the booking can be repeated then.
    # - `"detail"` [String, nil] Why it cannot: the time is taken, outside the hours or beyond what customers may book. Null when it can.
    module BookingRepeatPreviewDatesItem; end

    # The dates a booking can be repeated on. Nothing is booked.
    #
    # - `"object"` [String] (`"booking_repeat_preview"`)
    # - `"booking_id"` [String] The booking repeated.
    # - `"dates"` [Array<Hash>] (each {BookingRepeatPreviewDatesItem}) Each date asked for, in order.
    module BookingRepeatPreview; end

    # - `"every"` [String] (`"week"` | `"two_weeks"` | `"month"`; may be left out) For a series: how often it comes back after the booking, always at the same local time. `week` and `two_weeks` keep its weekday; `month` its day of the month, or the last one of a shorter month. Send it with `count`, or send `starts_at` instead.
    # - `"count"` [Integer] (may be left out) With `every`: how many bookings to add, the one that is repeated aside. Dates that already passed are skipped, so an old booking repeats from the next date on.
    # - `"starts_at"` [Array<String>] (may be left out) To book it again at times of your choice, in ISO 8601: one to duplicate the booking, several for dates with no fixed interval. Send it instead of `every` and `count`.
    # - `"professional_id"` [String] (may be left out) Who attends the copies. Left out, the same person.
    # - `"resource_id"` [String] (may be left out) The unit the copies take. Left out, the same one when the customer chooses the unit of that service, or the first free one when they do not.
    # - `"override_rules"` [Boolean] (may be left out) For a system the team operates: `true` books as the team would in the panel, as in `POST /bookings`. The minimum notice, the booking window and the records the business requires are not applied. Left out, `false`.
    module BookingRepeatPreviewCreate; end

    # - `"starts_at"` [String] When it starts now, in ISO 8601. The booking keeps its length. A rental by dates moves to that date, in the location's time zone, and keeps its hours too.
    # - `"professional_id"` [String] (may be left out) Who attends it now. Left out, the same person.
    # - `"resource_id"` [String] (may be left out) The unit it takes now. Left out, the same one.
    # - `"notify_customer"` [Boolean] (may be left out) Whether the customer is told on WhatsApp. Left out, they are.
    module BookingReschedule; end

    # - `"day_of_week"` [Integer] The day of the week, from 0 (Sunday) to 6 (Saturday).
    # - `"start_time"` [String] When it opens, as `HH:MM` in the location's time zone.
    # - `"end_time"` [String] When it closes, as `HH:MM` in the location's time zone.
    module BookingSettingsOpeningHoursItem; end

    # The rules a location takes bookings by. Free times and new bookings already follow them.
    #
    # - `"object"` [String] (`"booking_settings"`)
    # - `"location_id"` [String]
    # - `"timezone"` [String] The location's time zone, which its hours are read in.
    # - `"opening_hours"` [Array<Hash>] (each {BookingSettingsOpeningHoursItem}) When the location is usually open each week. An hours change (`GET /hours-changes`) replaces it on its dates. A professional or a unit with hours of their own follows those instead, kept inside an hours change of the location on its dates.
    # - `"booking_window_days"` [Integer, nil] How many days ahead a booking can be made: today and this many days after it. Null: no limit.
    # - `"min_notice_minutes"` [Integer] How long before it starts a time can still be booked. 0: any time that has not passed.
    # - `"confirmation_required"` [Boolean] Whether a time the customer picks in the chat waits for their confirmation before it is booked. A booking made through the API is booked at once.
    # - `"concurrent_limit"` [Integer] How many bookings of services without a professional or a unit may overlap at the location.
    module BookingSettings; end

    # A shift of the counter's till, from the cash it opened with to the cash counted at its close.
    #
    # - `"id"` [String]
    # - `"object"` [String] (`"cash_shift"`)
    # - `"location_id"` [String]
    # - `"status"` [String] (`"open"` | `"closed"`) `open` while the till is taking money, `closed` once its cash was counted.
    # - `"opened_at"` [String] A moment in UTC, in ISO 8601.
    # - `"opened_by"` [String, nil] Who opened the till, by their name in the workspace.
    # - `"closed_at"` [String, nil]
    # - `"closed_by"` [String, nil]
    # - `"opening_cash"` [Hash] ({Money}) The cash the till started with.
    # - `"sales_count"` [Integer] What the location was paid during the shift, one per thing paid: the counter's sales and charges, and the fees, bookings or classes recorded in cash, by card or otherwise, from the panel or through this API. A transfer recorded outside the counter is not in it: it is in the bank, not the drawer.
    # - `"sales_total"` [Hash] ({Money}) What those payments took, every way of paying together.
    # - `"expected_cash"` [Hash] ({Money}) The cash there should be: opening cash, cash taken and cash added, less cash taken out. While open, as it is now.
    # - `"counted_cash"` [Hash, nil] ({Money}) The cash counted when the till was closed.
    # - `"difference"` [Hash, nil] ({Money}) Counted less expected: above zero there was more cash than there should be, below zero less.
    # - `"notes"` [String, nil] What the team wrote when closing, such as why cash was missing.
    module CashShift; end

    # - `"method"` [String] (`"cash"` | `"bank_transfer"` | `"card"` | `"other"` | `"mercado_pago"` | `"cresium"` | `"stripe"`)
    # - `"amount"` [Hash] ({Money})
    module CashShiftDetailByMethodItem; end

    # - `"origin"` [String] (`"sale"` | `"order"` | `"appointment"` | `"rental"` | `"class"` | `"membership"` | `"other"`) What was paid: `sale` a counter sale, `order` an order placed elsewhere, `appointment` a booking, `rental` a rented resource, `class` a class, `membership` a membership fee, `other` a payment asked for on its own.
    # - `"amount"` [Hash] ({Money})
    # - `"count"` [Integer] How many things were paid.
    module CashShiftDetailByOriginItem; end

    # - `"id"` [String]
    # - `"kind"` [String] (`"in"` | `"out"`)
    # - `"amount"` [Hash] ({Money})
    # - `"reason"` [String]
    # - `"created_at"` [String] A moment in UTC, in ISO 8601.
    module CashShiftDetailMovementsItem; end

    # A till shift with what it took by each way of paying and by what it paid, and the cash moved by hand.
    #
    # - `"id"` [String]
    # - `"object"` [String] (`"cash_shift"`)
    # - `"location_id"` [String]
    # - `"status"` [String] (`"open"` | `"closed"`) `open` while the till is taking money, `closed` once its cash was counted.
    # - `"opened_at"` [String] A moment in UTC, in ISO 8601.
    # - `"opened_by"` [String, nil] Who opened the till, by their name in the workspace.
    # - `"closed_at"` [String, nil]
    # - `"closed_by"` [String, nil]
    # - `"opening_cash"` [Hash] ({Money}) The cash the till started with.
    # - `"sales_count"` [Integer] What the location was paid during the shift, one per thing paid: the counter's sales and charges, and the fees, bookings or classes recorded in cash, by card or otherwise, from the panel or through this API. A transfer recorded outside the counter is not in it: it is in the bank, not the drawer.
    # - `"sales_total"` [Hash] ({Money}) What those payments took, every way of paying together.
    # - `"expected_cash"` [Hash] ({Money}) The cash there should be: opening cash, cash taken and cash added, less cash taken out. While open, as it is now.
    # - `"counted_cash"` [Hash, nil] ({Money}) The cash counted when the till was closed.
    # - `"difference"` [Hash, nil] ({Money}) Counted less expected: above zero there was more cash than there should be, below zero less.
    # - `"notes"` [String, nil] What the team wrote when closing, such as why cash was missing.
    # - `"by_method"` [Array<Hash>] (each {CashShiftDetailByMethodItem}) What the shift took by each way of paying: as it was counted once closed, as it is now while open. `mercado_pago`, `cresium` and `stripe` are payments the buyer made live on screen through the business's Mercado Pago, Cresium or Stripe account (QR, checkout link, CVU transfer); they never count as cash in the drawer.
    # - `"by_origin"` [Array<Hash>] (each {CashShiftDetailByOriginItem}) What the shift took by what it paid: as it was counted once closed, as it is now while open.
    # - `"cash_in"` [Hash] ({Money}) Cash the team added by hand.
    # - `"cash_out"` [Hash] ({Money}) Cash the team took out by hand.
    # - `"movements"` [Array<Hash>] (each {CashShiftDetailMovementsItem}) Cash added or taken out by hand, newest first.
    module CashShiftDetail; end

    # - `"object"` [String] (`"list"`)
    # - `"data"` [Array<Hash>] (each {CashShift})
    # - `"next_cursor"` [String, nil] Send it as `cursor` to read the next page. Null on the last page.
    module CashShiftList; end

    # A group of products in a location's catalog.
    #
    # - `"id"` [String]
    # - `"object"` [String] (`"category"`)
    # - `"location_id"` [String]
    # - `"name"` [String]
    # - `"description"` [String, nil]
    # - `"active"` [Boolean] Whether the catalog still lists it.
    # - `"position"` [Integer] Where the business put it in the catalog, lowest first.
    # - `"created_at"` [String] A moment in UTC, in ISO 8601.
    # - `"updated_at"` [String] A moment in UTC, in ISO 8601.
    module Category; end

    # - `"object"` [String] (`"list"`)
    # - `"data"` [Array<Hash>] (each {Category})
    # - `"next_cursor"` [String, nil] Send it as `cursor` to read the next page. Null on the last page.
    module CategoryList; end

    # - `"id"` [String]
    # - `"external_id"` [String, nil]
    # - `"name"` [String, nil]
    # - `"phone"` [String, nil]
    module CheckInCustomer; end

    # One entry of a customer to a location.
    #
    # - `"id"` [String]
    # - `"object"` [String] (`"check_in"`)
    # - `"location_id"` [String]
    # - `"status"` [String] (`"valid"` | `"override"` | `"voided"`) `valid` came in with their membership; `override` was let in by the team though the door refused; `voided` was set aside and never counted.
    # - `"customer"` [Hash] ({CheckInCustomer})
    # - `"membership_id"` [String, nil] The membership the visit counts on, when there is one.
    # - `"access_check_id"` [String, nil]
    # - `"override_reason"` [String, nil]
    # - `"checked_in_at"` [String] A moment in UTC, in ISO 8601.
    module CheckIn; end

    # - `"access_check_id"` [String] The `id` of the access check that let them in.
    # - `"override_reason"` [String] (may be left out) Why someone the door refused is let in anyway. Required for a check that was not `allowed`; such a check-in spends no visit.
    module CheckInCreate; end

    # - `"object"` [String] (`"list"`)
    # - `"data"` [Array<Hash>] (each {CheckIn})
    # - `"next_cursor"` [String, nil] Send it as `cursor` to read the next page. Null on the last page.
    module CheckInList; end

    # - `"reason"` [String] Why it is cancelled. Everyone enrolled reads it.
    # - `"notify_customers"` [Boolean] (may be left out) Whether everyone enrolled is told on WhatsApp. Left out, they are.
    # - `"makeups"` [Boolean] (may be left out) Whether every member with a fixed slot in it keeps the class to make up another day. Left out, they do.
    module ClassCancel; end

    # - `"object"` [String] (`"list"`)
    # - `"data"` [Array<Hash>] (each {ClassSession})
    # - `"next_cursor"` [String, nil] Send it as `cursor` to read the next page. Null on the last page.
    module ClassList; end

    # - `"id"` [String]
    # - `"name"` [String]
    module ClassScheduleService; end

    # - `"id"` [String]
    # - `"name"` [String]
    module ClassScheduleProfessional; end

    # A class's weekly schedule: the days and time it runs. Its classes are written ahead from it, and members keep their fixed days on it.
    #
    # - `"id"` [String]
    # - `"object"` [String] (`"class_schedule"`)
    # - `"location_id"` [String]
    # - `"service"` [Hash] ({ClassScheduleService})
    # - `"professional"` [Hash, nil] ({ClassScheduleProfessional})
    # - `"weekdays"` [Array<Integer>] The days it runs, from 0 (Sunday) to 6 (Saturday).
    # - `"start_time"` [String] When it starts, as `HH:MM` in `timezone`.
    # - `"duration_minutes"` [Integer]
    # - `"capacity"` [Integer]
    # - `"timezone"` [String]
    # - `"starts_on"` [String]
    # - `"ends_on"` [String, nil] The last day it runs. Null while it has no end.
    # - `"status"` [String] (`"active"` | `"ended"`)
    # - `"next_class_at"` [String, nil] When its next class starts. Null when none is ahead.
    # - `"updated_at"` [String] A moment in UTC, in ISO 8601.
    module ClassSchedule; end

    # - `"object"` [String] (`"list"`)
    # - `"data"` [Array<Hash>] (each {ClassSchedule})
    # - `"next_cursor"` [String, nil] Send it as `cursor` to read the next page. Null on the last page.
    module ClassScheduleList; end

    # - `"price"` [Hash] ({Money})
    # - `"effective_on"` [String] The day it holds from, as `YYYY-MM-DD` in the location's time zone.
    module ClassServiceScheduledPrice; end

    # - `"id"` [String]
    # - `"name"` [String]
    module ClassServiceProfessionalsItem; end

    # A group class of the catalog, with what a seat costs.
    #
    # - `"id"` [String]
    # - `"object"` [String] (`"class_service"`)
    # - `"location_id"` [String]
    # - `"name"` [String]
    # - `"alternate_names"` [Array<String>] Other names customers use for it; the WhatsApp assistant understands them and its search finds it by them. Up to 8, 40 characters each.
    # - `"description"` [String, nil]
    # - `"duration_minutes"` [Integer, nil]
    # - `"capacity"` [Integer, nil] How many people a session takes, unless one says otherwise.
    # - `"price"` [Hash] ({Money}) What a single class costs today.
    # - `"trial_price"` [Hash, nil] ({Money}) What a trial class costs. Null when the class offers none.
    # - `"scheduled_price"` [Hash, nil] ({ClassServiceScheduledPrice}) The next list price the business scheduled, which a class for that day or later already costs. Null when none is scheduled.
    # - `"requires_professional"` [Boolean] Whether a session must have someone assigned to give it.
    # - `"professionals"` [Array<Hash>] (each {ClassServiceProfessionalsItem}) Who can give the class.
    # - `"active"` [Boolean] Whether the business still offers it.
    module ClassService; end

    # - `"object"` [String] (`"list"`)
    # - `"data"` [Array<Hash>] (each {ClassService})
    # - `"next_cursor"` [String, nil] Send it as `cursor` to read the next page. Null on the last page.
    module ClassServiceList; end

    # The class that is given, as the catalog names it.
    #
    # - `"id"` [String]
    # - `"name"` [String]
    module ClassSessionService; end

    # - `"id"` [String]
    # - `"name"` [String]
    module ClassSessionProfessional; end

    # How full the class is right now.
    #
    # - `"capacity"` [Integer]
    # - `"taken"` [Integer] Seats nobody else can take: people enrolled, and seats members keep with their fixed schedule.
    # - `"waitlisted"` [Integer] People in line for a seat that frees up.
    # - `"available"` [Integer] Seats one more person can still take.
    module ClassSessionSeats; end

    # One session of a group class, on a date, with its seats.
    #
    # - `"id"` [String]
    # - `"object"` [String] (`"class_session"`)
    # - `"location_id"` [String]
    # - `"status"` [String] (`"scheduled"` | `"canceled"`) `scheduled` is on; `canceled` will not happen.
    # - `"service"` [Hash] ({ClassSessionService}) The class that is given, as the catalog names it.
    # - `"professional"` [Hash, nil] ({ClassSessionProfessional}) Who gives it, when someone is assigned.
    # - `"starts_at"` [String] A moment in UTC, in ISO 8601.
    # - `"ends_at"` [String] A moment in UTC, in ISO 8601.
    # - `"schedule_id"` [String, nil] The weekly schedule the class comes from (`GET /class-schedules`). Null for a class added on its own.
    # - `"price"` [Hash] ({Money}) What one seat costs that day, taken as a single class (`kind: single`).
    # - `"trial_price"` [Hash, nil] ({Money}) What a trial class costs, when the class offers one. Null when it does not.
    # - `"seats"` [Hash] ({ClassSessionSeats}) How full the class is right now.
    # - `"created_at"` [String] A moment in UTC, in ISO 8601.
    # - `"updated_at"` [String] A moment in UTC, in ISO 8601.
    # - `"canceled_at"` [String, nil]
    module ClassSession; end

    # - `"id"` [String]
    # - `"external_id"` [String, nil]
    # - `"name"` [String, nil]
    # - `"phone"` [String, nil]
    module ConversationCustomer; end

    # Who the business is talking to.
    #
    # - `"name"` [String] How the panel names the chat: the name the business saved the contact under, else the customer's name, their WhatsApp profile name or their number.
    # - `"phone"` [String, nil] In E.164 format. Null when WhatsApp hides it.
    module ConversationContact; end

    # - `"id"` [String]
    # - `"name"` [String]
    module ConversationHeldBy; end

    # - `"id"` [String]
    # - `"name"` [String]
    module ConversationResponsible; end

    # - `"id"` [String]
    # - `"name"` [String]
    # - `"color"` [String]
    module ConversationLabelsItem; end

    # A contact's WhatsApp chat with the business as the panel's inbox lists it: who has it and whether it waits for a person. What was said is under its messages.
    #
    # - `"id"` [String]
    # - `"object"` [String] (`"conversation"`)
    # - `"location_id"` [String]
    # - `"customer"` [Hash, nil] ({ConversationCustomer}) The customer the contact is. Null while they are not one yet.
    # - `"contact"` [Hash] ({ConversationContact}) Who the business is talking to.
    # - `"status"` [String] (`"automated"` | `"handoff"` | `"resolved"`) `automated` while the assistant answers, `handoff` once it is the team's (the assistant asked for a person, or someone took it), and `resolved` after the team closed it. A resolved conversation the customer writes to again is `automated` again.
    # - `"handled_by"` [String] (`"assistant"` | `"team"`) Who answers the customer right now. `team` while a person holds the conversation, and always where the assistant is switched off.
    # - `"held_by"` [Hash, nil] ({ConversationHeldBy}) The person of the team who took the conversation in the panel. Null when nobody did.
    # - `"hold_until"` [String, nil] Until when the assistant stays out of the conversation; it moves on with each reply of the team. Null when there is no hold.
    # - `"handoff_reason"` [String, nil] (`"requested"` | `"failure"` | `"reschedule"` | `"cancel"` | `"unanswered"`) Why the conversation waits for a person nobody has taken yet: the customer `requested` one, a `failure` on our side, they tapped to `reschedule` or `cancel` while a person had the chat, or what they asked went `unanswered`. Null otherwise.
    # - `"responsible"` [Hash, nil] ({ConversationResponsible}) Who follows the case until it is resolved. Unlike `held_by`, it does not end with the hold.
    # - `"labels"` [Array<Hash>] (each {ConversationLabelsItem}) The labels the team put on the contact.
    # - `"unread"` [Integer, nil] How many of the customer's messages the person who created the API key has not read in the panel yet, up to 100. Null inside an event, which nobody in particular reads.
    # - `"service_window_open"` [Boolean] Whether the customer wrote in the last 24 hours. Only then does WhatsApp take a free-text message, so only then can one be sent here.
    # - `"service_window_closes_at"` [String, nil] When that window closes. Null when it is closed.
    # - `"last_message_at"` [String] When the conversation last moved.
    # - `"last_message_from"` [String, nil] (`"customer"` | `"assistant"` | `"team"`) Who sent the last message, when it is known.
    module Conversation; end

    # - `"object"` [String] (`"list"`)
    # - `"data"` [Array<Hash>] (each {Conversation})
    # - `"next_cursor"` [String, nil] Send it as `cursor` to read the next page. Null on the last page.
    module ConversationList; end

    # - `"type"` [String]
    # - `"number"` [String]
    module CustomerDocument; end

    # Someone the business serves.
    #
    # - `"id"` [String]
    # - `"object"` [String] (`"customer"`)
    # - `"external_id"` [String, nil] Your own id for the customer. Unique in the workspace. Use it to address the customer as `ext:<external_id>`.
    # - `"name"` [String, nil]
    # - `"phone"` [String, nil] In E.164 format.
    # - `"email"` [String, nil]
    # - `"document"` [Hash, nil] ({CustomerDocument}) The customer's identity document, when known.
    # - `"default_address"` [String, nil]
    # - `"whatsapp_opted_out"` [Boolean] Whether the customer asked to stop receiving automated WhatsApp messages.
    # - `"source"` [String] (`"whatsapp"` | `"dashboard"` | `"counter"` | `"import"` | `"api"` | `"system"`) Where the customer came from: they wrote on WhatsApp, the team added them in the panel (`dashboard`) or at the counter for a delivery, a spreadsheet import, this API, or Wonkka itself.
    # - `"trial_class_available"` [Boolean] Whether the customer can still take a trial class (`kind: trial`), where a class offers one: they have not taken theirs and were never a member.
    # - `"created_at"` [String] A moment in UTC, in ISO 8601.
    # - `"updated_at"` [String] A moment in UTC, in ISO 8601.
    module Customer; end

    # - `"count"` [Integer] How many past operations are still owed.
    # - `"total"` [Hash] ({Money})
    module CustomerInsightsUnpaid; end

    # What a location knows about a customer from their history, as the panel's customer sheet shows it.
    #
    # - `"object"` [String] (`"customer_insights"`)
    # - `"customer_id"` [String]
    # - `"location_id"` [String] The location these figures were counted at.
    # - `"segment"` [String] (`"first_visit"` | `"new"` | `"regular"` | `"lapsed"`) Where the customer stands: `first_visit` has not come yet, `new` came a few times, `regular` keeps coming, and `lapsed` has been away for longer than they usually are.
    # - `"whatsapp_status"` [String] (`"reachable"` | `"no_phone"` | `"opted_out"` | `"not_allowed"` | `"automations_off"`) Whether Wonkka's automatic WhatsApp messages reach the customer at this location: `reachable`; `no_phone`; `opted_out`, they asked not to be written to; `not_allowed`, the business limited who the assistant talks to and they are left out; `automations_off`, the assistant is switched off.
    # - `"visits"` [Integer] Bookings, rentals and classes that already started and the customer kept.
    # - `"no_shows"` [Integer] Visits the customer was marked absent from.
    # - `"canceled"` [Integer] Bookings and classes that were cancelled, by anyone.
    # - `"attendance_rate"` [Float, nil] The share of started visits the customer came to, from 0 to 1. Null before any.
    # - `"spent"` [Hash] ({Money}) What the customer paid the location so far.
    # - `"unpaid"` [Hash, nil] ({CustomerInsightsUnpaid}) Past operations with a price and no payment recorded. Null when nothing is owed, or the location does not record payments.
    # - `"first_visit_at"` [String, nil]
    # - `"last_visit_at"` [String, nil]
    # - `"next_visit_at"` [String, nil] When their next booking, rental or class starts. Null when none is ahead.
    # - `"average_days_between_visits"` [Float, nil] Null until the customer came at least twice.
    module CustomerInsights; end

    # - `"object"` [String] (`"list"`)
    # - `"data"` [Array<Hash>] (each {Customer})
    # - `"next_cursor"` [String, nil] Send it as `cursor` to read the next page. Null on the last page.
    module CustomerList; end

    # - `"code"` [String]
    # - `"status"` [String] (`"available"` | `"reserved"` | `"redeemed"` | `"expired"` | `"voided"`) `reserved` is held by a purchase waiting for its payment; `voided` was taken back by the business.
    # - `"expires_at"` [String, nil]
    module CustomerLoyaltyCardsItemRewardsItem; end

    # - `"program_id"` [String]
    # - `"program_name"` [String]
    # - `"stamps"` [Integer]
    # - `"stamps_required"` [Integer]
    # - `"rewards"` [Array<Hash>] (each {CustomerLoyaltyCardsItemRewardsItem}) Its rewards: each is a personal discount code, good at any checkout that takes a code (`discount_code` when quoting or creating an order).
    module CustomerLoyaltyCardsItem; end

    # - `"object"` [String] (`"customer_loyalty"`)
    # - `"customer_id"` [String]
    # - `"cards"` [Array<Hash>] (each {CustomerLoyaltyCardsItem})
    module CustomerLoyalty; end

    # What the team keeps written about a customer. Private to the team: never shown to the customer or to the assistant.
    #
    # - `"object"` [String] (`"customer_notes"`)
    # - `"customer_id"` [String]
    # - `"notes"` [String, nil] Null when the team keeps none.
    module CustomerNotes; end

    # - `"notes"` [String, nil] The notes as they should read from now on: they replace what was there. `null` or an empty text clears them.
    module CustomerNotesWrite; end

    # Whose it is. Their name and phone are read from `GET /customers/{id}`, with its own scope.
    #
    # - `"id"` [String]
    # - `"external_id"` [String, nil]
    module CustomerRecordCustomer; end

    # The record type.
    #
    # - `"id"` [String]
    # - `"name"` [String, nil] What the business calls it. Null when the type is `restricted`.
    # - `"restricted"` [Boolean] Whether only some of the team may read its records. Its name then stays out of the API.
    module CustomerRecordType; end

    # That a customer has a record: which, from when and until when. What it says, its files and its signature are never part of the API.
    #
    # - `"id"` [String]
    # - `"object"` [String] (`"customer_record"`)
    # - `"location_id"` [String]
    # - `"customer"` [Hash] ({CustomerRecordCustomer}) Whose it is. Their name and phone are read from `GET /customers/{id}`, with its own scope.
    # - `"attendee_name"` [String, nil] Who it is about, when it is someone the customer books for, such as their son. Null: the customer themselves.
    # - `"type"` [Hash] ({CustomerRecordType}) The record type.
    # - `"booking_id"` [String, nil] The visit it was written for, when there is one.
    # - `"standing"` [String] (`"valid"` | `"expiring"` | `"expired"`)
    # - `"signed"` [Boolean] Whether it was signed. A signed record never changes.
    # - `"filled_by_customer"` [Boolean] Whether the customer filled it in from a link.
    # - `"recorded_at"` [String] The date on the record.
    # - `"expires_at"` [String, nil] When it stops being valid. Null: never.
    # - `"created_at"` [String] A moment in UTC, in ISO 8601.
    module CustomerRecord; end

    # - `"object"` [String] (`"list"`)
    # - `"data"` [Array<Hash>] (each {CustomerRecord})
    # - `"next_cursor"` [String, nil] Send it as `cursor` to read the next page. Null on the last page.
    module CustomerRecordList; end

    # The record type.
    #
    # - `"id"` [String]
    # - `"name"` [String, nil] What the business calls it. Null when the type is `restricted`.
    # - `"restricted"` [Boolean] Whether only some of the team may read its records. Its name then stays out of the API.
    module CustomerRecordStandingTypesItemType; end

    # - `"id"` [String]
    # - `"created_at"` [String] A moment in UTC, in ISO 8601.
    # - `"expires_at"` [String] A moment in UTC, in ISO 8601.
    module CustomerRecordStandingTypesItemOpenRequest; end

    # - `"type"` [Hash] ({CustomerRecordStandingTypesItemType}) The record type.
    # - `"required"` [Boolean] Whether a booking or the door asks for it.
    # - `"standing"` [String, nil] (`"missing"` | `"valid"` | `"expiring"` | `"expired"`) `missing`: never given. `valid`. `expiring`: valid, with 15 days or less left. `expired`. Null for a type written on each visit, which nobody owes.
    # - `"expires_at"` [String, nil] When the one that lasts longest stops being valid, or stopped. Null when there is none or it never expires.
    # - `"open_request"` [Hash, nil] ({CustomerRecordStandingTypesItemOpenRequest}) The link the customer has and did not answer yet, if any. `POST /record-requests` gives its `url` again.
    module CustomerRecordStandingTypesItem; end

    # How a customer stands with each record the business keeps.
    #
    # - `"object"` [String] (`"customer_record_standing"`)
    # - `"customer_id"` [String]
    # - `"attendee_name"` [String, nil] Who it is about, when it is someone the customer books for, such as their son. Null: the customer themselves.
    # - `"location_id"` [String]
    # - `"types"` [Array<Hash>] (each {CustomerRecordStandingTypesItem})
    module CustomerRecordStanding; end

    # - `"type"` [String] (may be left out)
    # - `"number"` [String]
    module CustomerWriteDocument; end

    # - `"name"` [String, nil] (may be left out)
    # - `"phone"` [String, nil] (may be left out) In E.164 format.
    # - `"email"` [String, nil] (may be left out)
    # - `"document"` [Hash, nil] ({CustomerWriteDocument}; may be left out)
    # - `"default_address"` [String, nil] (may be left out)
    # - `"whatsapp_opted_out"` [Boolean] (may be left out) Send `true` to record that the customer asked not to be written to: Wonkka stops its automatic WhatsApp messages to them. It cannot be cleared here: writing again is the customer's own decision.
    module CustomerWrite; end

    # - `"id"` [String] Send it as `fulfillment.delivery_zone_id`.
    # - `"name"` [String]
    # - `"fee"` [Hash, nil] ({Money}) The zone's own delivery fee. Null when it has none and the general fee applies.
    module DeliveryOptionsZonesItem; end

    # - `"id"` [String] Send it as `fulfillment.delivery_slot_id`.
    # - `"name"` [String]
    # - `"starts_at"` [String] A moment in UTC, in ISO 8601.
    # - `"ends_at"` [String] A moment in UTC, in ISO 8601.
    # - `"fee"` [Hash, nil] ({Money}) What a delivery in it costs, for the zone asked about. Null when the slot does not go to that zone.
    # - `"capacity"` [Integer, nil] Deliveries it takes that day. Null is no limit.
    # - `"booked"` [Integer] Deliveries already in it.
    # - `"status"` [String] (`"open"` | `"full"` | `"over"` | `"closed"` | `"not_here"` | `"closed_for_orders"`) `open` takes the order. `full` reached its limit. `over` already ended. `closed`: the business is closed then. `not_here`: it does not go to that zone. `closed_for_orders`: too close to its start.
    module DeliveryOptionsSlotsItem; end

    # Where and when a location delivers.
    #
    # - `"object"` [String] (`"delivery_options"`)
    # - `"location_id"` [String]
    # - `"date"` [String, nil] The day the slots are read for. Null when the business has no delivery slots.
    # - `"timezone"` [String] The location's time zone, which `date` is read in.
    # - `"zones"` [Array<Hash>] (each {DeliveryOptionsZonesItem}) The zones the business delivers to. Empty when it drew none.
    # - `"slots"` [Array<Hash>] (each {DeliveryOptionsSlotsItem}) The delivery slots that run that day, earliest first. Empty when the business delivers at any time.
    module DeliveryOptions; end

    # - `"name"` [String]
    # - `"price"` [Hash] ({Money})
    # - `"note"` [String, nil]
    module DiningSettingsCover; end

    # - `"suggested"` [Boolean] Whether a tip is suggested when a table is charged.
    # - `"percents"` [Array<Integer>] The percentages suggested, none of them chosen.
    # - `"minimum_percent"` [Integer, nil] The least a tip must be, where the country's law sets one: a payment with less is refused. Null elsewhere.
    module DiningSettingsTips; end

    # - `"open"` [Boolean]
    # - `"changes_at"` [String, nil] When it stops taking orders, or takes them again. Null when that is not known.
    module DiningSettingsKitchen; end

    # - `"id"` [String]
    # - `"name"` [String]
    module DiningSettingsWaitersItem; end

    # - `"id"` [String]
    # - `"name"` [String]
    # - `"outdoors"` [Boolean]
    # - `"covered"` [Boolean]
    # - `"heated"` [Boolean]
    # - `"bookable"` [Boolean] Whether a customer may ask to sit there.
    module DiningSettingsAreasItem; end

    # - `"enabled"` [Boolean] Whether customers can reserve a table.
    # - `"duration_minutes"` [Integer] How long a table is kept for whoever reserved it.
    # - `"max_guests"` [Integer] The largest group that reserves on its own; the team arranges a bigger one.
    # - `"notice_minutes"` [Integer] How long before it a time can still be reserved.
    # - `"days_ahead"` [Integer] How many days ahead a table can be reserved.
    # - `"deposit_per_guest"` [Hash, nil] ({Money}) What the business asks per person to keep a table, taken off the bill. Null when it asks nothing.
    # - `"refund_hours"` [Integer, nil] A customer who cancels this many hours before gets the deposit back. Null: it is not returned.
    module DiningSettingsReservations; end

    # How a location's dining room works.
    #
    # - `"object"` [String] (`"dining_settings"`)
    # - `"location_id"` [String]
    # - `"timezone"` [String] The location's time zone, which its hours are read in.
    # - `"cover"` [Hash, nil] ({DiningSettingsCover}) What each person who pays it is charged with a table's first order. Null when none is charged. Wonkka adds it by itself: never send it as an item.
    # - `"pay_ahead"` [Boolean] Whether an order a diner sends from the table's QR is paid before it goes to the kitchen.
    # - `"tips"` [Hash] ({DiningSettingsTips})
    # - `"kitchen"` [Hash, nil] ({DiningSettingsKitchen}) Whether the kitchen takes orders now. Null when it keeps no hours of its own.
    # - `"waiters"` [Array<Hash>] (each {DiningSettingsWaitersItem}) Who serves tables, for a bill and its tips.
    # - `"areas"` [Array<Hash>] (each {DiningSettingsAreasItem}) The parts of the room with tables.
    # - `"reservations"` [Hash] ({DiningSettingsReservations})
    module DiningSettings; end

    # - `"id"` [String]
    # - `"name"` [String]
    module DiningTableFloor; end

    # - `"id"` [String]
    # - `"name"` [String]
    module DiningTableArea; end

    # A table of the dining room.
    #
    # - `"id"` [String]
    # - `"object"` [String] (`"table"`)
    # - `"location_id"` [String]
    # - `"name"` [String] Its name or number, as the team and its QR say it.
    # - `"seats"` [Integer] How many people it sits.
    # - `"floor"` [Hash] ({DiningTableFloor})
    # - `"area"` [Hash, nil] ({DiningTableArea}) The part of the room it is in: a zone, the bar, or its floor when it is in none. Null when nothing says.
    # - `"status"` [String] (`"free"` | `"taken"` | `"new_order"` | `"calling"` | `"bill_requested"` | `"ready"`) What it needs now, the most urgent first: `new_order` has an order nobody accepted, `calling` asked for someone, `bill_requested` asked for the bill, `ready` has dishes to bring, `taken` is in use and needs nothing, and `free` has no open bill.
    # - `"bill_id"` [String, nil] Its open bill. Null while it is free.
    # - `"next_reservation_id"` [String, nil] The next reservation the team gave this table, when it is within three hours.
    # - `"menu_url"` [String, nil] The digital menu for this table, which its QR opens: an order sent from it goes on the table's bill. Null when the business has no site.
    module DiningTable; end

    # - `"object"` [String] (`"list"`)
    # - `"data"` [Array<Hash>] (each {DiningTable})
    # - `"next_cursor"` [String, nil] Send it as `cursor` to read the next page. Null on the last page.
    module DiningTableList; end

    # - `"type"` [String] (`"percentage"` | `"fixed"`)
    # - `"percent"` [Float, nil] The share taken off, for `percentage`: 10 is 10%.
    # - `"amount"` [Hash, nil] ({Money}) The amount taken off the order, for `fixed`.
    module DiscountCodeDiscount; end

    # A code a customer types to get a discount.
    #
    # - `"id"` [String]
    # - `"object"` [String] (`"discount_code"`)
    # - `"code"` [String] What the customer types, in upper case.
    # - `"description"` [String, nil]
    # - `"status"` [String] (`"draft"` | `"active"` | `"inactive"` | `"archived"`) Only an `active` code can be used.
    # - `"discount"` [Hash] ({DiscountCodeDiscount})
    # - `"max_discount"` [Hash, nil] ({Money}) The most it takes off one order; null is no cap.
    # - `"min_subtotal"` [Hash, nil] ({Money}) What the order must add up to; null is any amount.
    # - `"starts_at"` [String, nil]
    # - `"ends_at"` [String, nil]
    # - `"max_uses"` [Integer, nil] How many times it can be used in all; null is no limit.
    # - `"max_uses_per_customer"` [Integer, nil]
    # - `"uses"` [Integer] Purchases that were confirmed with it.
    # - `"eligibility"` [String] (`"all"` | `"first_purchase"` | `"selected"`) `all` is anyone, `first_purchase` only who never bought, and `selected` the customers the business picked.
    # - `"public"` [Boolean] Whether the assistant may offer it; otherwise the customer has to know it.
    module DiscountCode; end

    # The amount it takes off the order. Send this or `percent`.
    #
    # - `"amount"` [Integer]
    # - `"currency"` [String] Must be the workspace's currency.
    module DiscountCodeCreateAmount; end

    # The most it takes off one order.
    #
    # - `"amount"` [Integer]
    # - `"currency"` [String] Must be the workspace's currency.
    module DiscountCodeCreateMaxDiscount; end

    # What the order must add up to.
    #
    # - `"amount"` [Integer]
    # - `"currency"` [String] Must be the workspace's currency.
    module DiscountCodeCreateMinSubtotal; end

    # - `"code"` [String] Letters, digits, `-` and `_`. Stored in upper case; unique in the workspace.
    # - `"description"` [String] (may be left out)
    # - `"percent"` [Float] (may be left out) The share it takes off, from 0.01 to 100. Send this or `amount`.
    # - `"amount"` [Hash] ({DiscountCodeCreateAmount}; may be left out) The amount it takes off the order. Send this or `percent`.
    # - `"max_discount"` [Hash] ({DiscountCodeCreateMaxDiscount}; may be left out) The most it takes off one order.
    # - `"min_subtotal"` [Hash] ({DiscountCodeCreateMinSubtotal}; may be left out) What the order must add up to.
    # - `"starts_at"` [String] (may be left out)
    # - `"ends_at"` [String] (may be left out)
    # - `"max_uses"` [Integer] (may be left out)
    # - `"max_uses_per_customer"` [Integer] (may be left out)
    # - `"first_purchase_only"` [Boolean] (may be left out) Only for customers who never bought. Left out, anyone.
    # - `"public"` [Boolean] (may be left out) Whether the assistant may offer it. Left out, it may; send `false` for a code only whoever has it knows.
    # - `"payment_methods"` [Array<String>] (each `"online"` | `"online_transfer"` | `"bank_transfer"` | `"cash"`; may be left out) The ways of paying it is good for. Left out, any.
    # - `"product_ids"` [Array<String>] (may be left out) The products it discounts: each one's `id`, or `ext:` followed by your `external_id`. Left out with `category_ids`, everything.
    # - `"category_ids"` [Array<String>] (may be left out)
    module DiscountCodeCreate; end

    # - `"object"` [String] (`"list"`)
    # - `"data"` [Array<Hash>] (each {DiscountCode})
    # - `"next_cursor"` [String, nil] Send it as `cursor` to read the next page. Null on the last page.
    module DiscountCodeList; end

    # - `"product_id"` [String] The product's `id`, or `ext:` followed by your `external_id`.
    # - `"quantity"` [Integer]
    module DiscountCodeValidateItemsItem; end

    # - `"code"` [String]
    # - `"customer_id"` [String] Who would use it: the customer's `id`, or `ext:` followed by your `external_id`.
    # - `"items"` [Array<Hash>] (each {DiscountCodeValidateItemsItem})
    # - `"payment_method"` [String] (`"online"` | `"online_transfer"` | `"bank_transfer"` | `"cash"`; may be left out) How the customer would pay; some codes are good for some ways only.
    module DiscountCodeValidate; end

    # Whether a customer can use a discount code on some products.
    #
    # - `"object"` [String] (`"discount_code_validation"`)
    # - `"code"` [String]
    # - `"valid"` [Boolean]
    # - `"reason"` [String, nil] (`"not_found"` | `"inactive"` | `"not_started"` | `"expired"` | `"minimum_not_reached"` | `"payment_method"` | `"not_eligible"` | `"limit_reached"` | `"not_applicable"` | `"gift_card_used"`) Why it cannot be used, when `valid` is false. `not_found`: no such code. `inactive`: switched off. `not_started` and `expired`: outside its dates. `minimum_not_reached`: the products add up to too little. `payment_method`: not for that way of paying. `not_eligible`: not for this customer. `limit_reached`: used up. `not_applicable`: none of the products take it.
    # - `"message"` [String, nil] The reason as the customer is told, in the business's language.
    # - `"subtotal"` [Hash] ({Money}) What the products add up to at their list prices.
    # - `"discount"` [Hash] ({Money}) What the code would take off these products; 0 when it is not valid. An order's promotions may save more, and then the code is set aside: `POST /orders/quote` says what an order really pays.
    module DiscountCodeValidation; end

    # A chargeback: a customer contested a card payment with their bank. It is answered in the provider's own dashboard; the payment keeps its history.
    #
    # - `"id"` [String]
    # - `"object"` [String] (`"dispute"`)
    # - `"payment_id"` [String]
    # - `"location_id"` [String]
    # - `"status"` [String] (`"open"` | `"won"` | `"lost"`) `open` waits for the bank's decision; `won` gave the money back to the business; `lost` kept it with the customer.
    # - `"amount"` [Hash] ({Money}) What the customer contested.
    # - `"reason"` [String, nil] Why, as the provider reports it.
    # - `"evidence_due_at"` [String, nil] Until when the business can send its evidence, in the provider's own dashboard. Null when the provider set no deadline.
    # - `"opened_at"` [String] When the provider reported the chargeback.
    # - `"resolved_at"` [String, nil]
    # - `"updated_at"` [String] A moment in UTC, in ISO 8601.
    module Dispute; end

    # - `"object"` [String] (`"list"`)
    # - `"data"` [Array<Hash>] (each {Dispute})
    # - `"next_cursor"` [String, nil] Send it as `cursor` to read the next page. Null on the last page.
    module DisputeList; end

    # - `"id"` [String]
    # - `"name"` [String]
    module EnrollmentClassSessionService; end

    # The class the seat is in.
    #
    # - `"id"` [String]
    # - `"service"` [Hash] ({EnrollmentClassSessionService})
    # - `"starts_at"` [String] A moment in UTC, in ISO 8601.
    # - `"ends_at"` [String] A moment in UTC, in ISO 8601.
    module EnrollmentClassSession; end

    # - `"id"` [String]
    # - `"external_id"` [String, nil]
    # - `"name"` [String, nil]
    # - `"phone"` [String, nil]
    module EnrollmentCustomer; end

    # A customer's seat in a class.
    #
    # - `"id"` [String]
    # - `"object"` [String] (`"enrollment"`)
    # - `"reference"` [String, nil] The enrollment's number, as the business and the customer read it. Null while the person only waits in line.
    # - `"location_id"` [String]
    # - `"status"` [String] (`"enrolled"` | `"waitlisted"` | `"canceled"`) `enrolled` has a seat; `waitlisted` is in line for one; `canceled` gave it up.
    # - `"class_session"` [Hash] ({EnrollmentClassSession}) The class the seat is in.
    # - `"customer"` [Hash] ({EnrollmentCustomer})
    # - `"seats"` [Integer] How many seats the customer took.
    # - `"trial"` [Boolean] Whether it is the customer's trial class.
    # - `"no_show"` [Boolean] Whether the team marked that the customer did not come. The same as `attendance: no_show`.
    # - `"attendance"` [String, nil] (`"attended"` | `"no_show"`) Whether the customer came. `no_show`: the team marked them absent. `attended`: the class started and nobody marked them absent. Wonkka keeps only who was absent from a class, so `attended` is what every started class reads until someone is marked `no_show`: it does not mean anyone checked them in. Null while the class has not started, and for a place that is waiting or cancelled.
    # - `"waitlisted_at"` [String, nil] Since when they wait in line, which is their place in it. Null for a seat taken right away.
    # - `"offer_expires_at"` [String, nil] Until when the seat that freed up is kept for them, while they are `waitlisted` and were offered it. Null when no offer is open.
    # - `"cancellation_reason"` [String, nil] Why the team cancelled it, in their words. Null when it is not cancelled, and when the customer gave it up or it ended by itself.
    # - `"membership_id"` [String, nil] The membership that pays for the seat, when the customer's plan covers it.
    # - `"total"` [Hash] ({Money})
    # - `"paid"` [Hash] ({Money}) What the business collected and still keeps, online or by hand: everything collected less `refunded`.
    # - `"refunded"` [Hash] ({Money}) What was given back to the customer, of what they had paid.
    # - `"balance"` [Hash] ({Money}) What is still owed: `total` less everything collected, which is `paid` plus `refunded`, and never below 0. A refund does not reopen the debt: paid in full and then refunded in full, it reads `paid` 0, `refunded` the total and `balance` 0.
    # - `"created_at"` [String] A moment in UTC, in ISO 8601.
    # - `"updated_at"` [String] A moment in UTC, in ISO 8601.
    # - `"canceled_at"` [String, nil]
    module Enrollment; end

    # - `"attendance"` [String] (`"attended"` | `"no_show"` | `"clear"`) `no_show`: they did not come, which gives the seat back. `attended` and `clear` do the same thing: both take that mark off. Wonkka keeps only who was absent from a class, so there is no separate "came" mark to set or to clear, and the enrollment's `attendance` reads `attended` afterwards.
    module EnrollmentAttendance; end

    # - `"reason"` [String] Why it is cancelled. The customer reads it.
    # - `"notify_customer"` [Boolean] (may be left out) Whether the customer is told on WhatsApp. Left out, they are.
    # - `"makeup"` [Boolean] (may be left out) For a member's class from their fixed days: `true` leaves it to make up another day, `false` does not. Left out, the plan's rules decide.
    module EnrollmentCancel; end

    # - `"customer_id"` [String] Who takes the seat: the customer's `id`, or `ext:` followed by your `external_id`. Create the customer first with `PUT /customers/{id}`.
    # - `"class_session_id"` [String] The class, from `GET /classes`.
    # - `"kind"` [String] (`"single"` | `"trial"` | `"makeup"` | `"membership"`; may be left out) `single` is one class at the class's price that day. `trial` is the customer's trial class, at the trial price, where the class offers one and they have not taken theirs. `makeup` seats a member in place of a class of their fixed schedule they skipped (`makeup_of_class_session_id`), covered by their plan. `membership` seats a member with their plan in a class outside their fixed schedule: it takes one use of the benefit that covers the class, of that class's week or of the period, and charges nothing. Left out, `single`.
    # - `"makeup_of_class_session_id"` [String] (may be left out) With `kind: makeup`, the class the member skipped and makes up here: a `class_session_id` of their membership's `makeups`.
    # - `"membership_id"` [String] (may be left out) With `kind: membership`, the membership whose plan pays for the seat. Left out, the customer's membership that covers the class.
    # - `"waitlist"` [Boolean] (may be left out) What to do when the class is full: `true` puts the customer in line (`status: waitlisted`), and Wonkka offers them the seat on WhatsApp when one frees up. Left out, a full class answers `enrollment.rejected`. With `kind: membership` the plan has to cover the class now, and its use is taken, checked again, when they take the seat they are offered. A trial class and a make-up never wait in line.
    module EnrollmentCreate; end

    # - `"object"` [String] (`"list"`)
    # - `"data"` [Array<Hash>] (each {Enrollment})
    # - `"next_cursor"` [String, nil] Send it as `cursor` to read the next page. Null on the last page.
    module EnrollmentList; end

    # - `"class_session_id"` [String] The class they come to instead: another session of the same class, from `GET /classes`.
    module EnrollmentMove; end

    # What was collected. Left out, it is everything the enrollment still owes.
    #
    # - `"amount"` [Integer]
    # - `"currency"` [String]
    module EnrollmentPaymentAmount; end

    # - `"method"` [String] (`"cash"` | `"bank_transfer"` | `"card"` | `"other"`) How the customer paid.
    # - `"amount"` [Hash] ({EnrollmentPaymentAmount}; may be left out) What was collected. Left out, it is everything the enrollment still owes.
    # - `"external_id"` [String] (may be left out) Your id for the payment. Sending the same one again records nothing new, so a retry is safe.
    # - `"note"` [String] (may be left out)
    # - `"notify_customer"` [Boolean] (may be left out) Whether the customer gets the receipt on WhatsApp. Left out, the business's own rule decides.
    module EnrollmentPayment; end

    # - `"path"` [String] The parameter or field that is wrong.
    # - `"message"` [String]
    module ErrorIssuesItem; end

    # Why a request failed.
    #
    # - `"code"` [String] (`"auth.missing_key"` | `"auth.invalid_key"` | `"auth.revoked_key"` | `"auth.expired_key"` | `"auth.invalid_token"` | `"auth.insufficient_scope"` | `"location.required"` | `"location.not_found"` | `"location.forbidden"` | `"product.not_found"` | `"product.cannot_delete"` | `"product.stock_not_counted"` | `"product.stock_out_of_range"` | `"product_option.rejected"` | `"advanced_catalog.required"` | `"discount_code.rejected"` | `"order.undo_expired"` | `"order.cannot_reschedule"` | `"order.cannot_delay"` | `"order.not_found"` | `"booking.rejected"` | `"booking.cannot_cancel"` | `"booking.cannot_reschedule"` | `"booking.cannot_extend"` | `"booking.attendance_rejected"` | `"professional.not_found"` | `"block.not_found"` | `"block.rejected"` | `"assistant_knowledge.rejected"` | `"hours_change.not_found"` | `"dining.not_enabled"` | `"table_bill.not_found"` | `"table_bill.closed"` | `"table_bill.rejected"` | `"table_bill.order_rejected"` | `"table_bill.payment_rejected"` | `"table_bill.cannot_close"` | `"table_reservation.not_found"` | `"table_reservation.rejected"` | `"table_reservation.cannot_cancel"` | `"hours_change.rejected"` | `"bookings.not_enabled"` | `"service.not_found"` | `"class.not_found"` | `"enrollment.not_found"` | `"gift_card.not_found"` | `"gift_card.rejected"` | `"membership.not_found"` | `"enrollment.rejected"` | `"enrollment.cannot_cancel"` | `"classes.not_enabled"` | `"membership.rejected"` | `"membership.cannot_cancel"` | `"work_orders.not_enabled"` | `"work_order.not_found"` | `"work_order.rejected"` | `"work_order.stale"` | `"work_order.payment_rejected"` | `"work_order_item.not_found"` | `"work_order_stage.not_found"` | `"asset.not_found"` | `"asset.rejected"` | `"memberships.not_enabled"` | `"membership.cannot_pause"` | `"membership.cannot_resume"` | `"membership.cannot_renew"` | `"membership.schedule_rejected"` | `"membership.benefit_rejected"` | `"class.cannot_cancel"` | `"enrollment.cannot_move"` | `"enrollment.attendance_rejected"` | `"records.not_enabled"` | `"record_type.not_found"` | `"record_request.not_found"` | `"record_request.rejected"` | `"access.not_enabled"` | `"access_check.not_found"` | `"check_in.rejected"` | `"booking.not_found"` | `"order.cannot_move"` | `"order.changed"` | `"order.rejected"` | `"order.cannot_change"` | `"order.payment_rejected"` | `"payments.not_enabled"` | `"api_key.owner_missing"` | `"webhook.invalid_url"` | `"webhook_endpoint.not_found"` | `"webhook_endpoint.limit_reached"` | `"webhook_endpoint.disabled"` | `"webhook_delivery.not_found"` | `"webhook_delivery.already_delivered"` | `"webhook_delivery.in_progress"` | `"quote.not_found"` | `"payment.not_found"` | `"payment.rejected"` | `"booking.payment_rejected"` | `"enrollment.payment_rejected"` | `"live_charge.not_found"` | `"live_charge.rejected"` | `"refund.not_found"` | `"refund.rejected"` | `"dispute.not_found"` | `"membership.coupon_rejected"` | `"invoice.not_found"` | `"customer.not_found"` | `"customer.phone_taken"` | `"customer.document_taken"` | `"customer.identity_conflict"` | `"conversation.not_found"` | `"conversations.not_available"` | `"conversation.window_closed"` | `"conversation.held_by_other"` | `"conversation.send_failed"` | `"conversation.rejected"` | `"commerce.not_enabled"` | `"counter.not_enabled"` | `"cash_shift.not_found"` | `"option_answer.not_found"` | `"request.invalid"` | `"request.invalid_json"` | `"request.unsupported_media_type"` | `"request.too_large"` | `"request.invalid_cursor"` | `"request.not_found"` | `"request.method_not_allowed"` | `"idempotency.invalid_key"` | `"idempotency.key_reused"` | `"idempotency.in_progress"` | `"rate_limit.exceeded"` | `"server.error"`) A stable identifier for the error. Branch on this, never on `message`.
    # - `"message"` [String] What went wrong and how to fix it, for a developer.
    # - `"request_id"` [String] Send this to support to have the request traced.
    # - `"issues"` [Array<Hash>] (each {ErrorIssuesItem}; may be left out) Each problem with the request, for `request.invalid`.
    module Error; end

    # Something that changed in the workspace.
    #
    # - `"id"` [String]
    # - `"object"` [String] (`"event"`)
    # - `"type"` [String] (`"order.created"` | `"order.updated"` | `"order.overdue"` | `"order_intake.updated"` | `"product.created"` | `"product.updated"` | `"product.deleted"` | `"product.stock_changed"` | `"table_bill.opened"` | `"table_bill.updated"` | `"table_bill.closed"` | `"table_reservation.created"` | `"table_reservation.updated"` | `"booking.created"` | `"booking.updated"` | `"class_session.created"` | `"class_session.updated"` | `"enrollment.created"` | `"enrollment.updated"` | `"enrollment.waitlist_offered"` | `"membership.created"` | `"membership.updated"` | `"membership.payment_due"` | `"membership.payment_paid"` | `"membership.expired"` | `"membership.plan_change_requested"` | `"membership.renewal_requested"` | `"check_in.created"` | `"work_order.created"` | `"work_order.updated"` | `"asset.created"` | `"asset.updated"` | `"service.created"` | `"service.updated"` | `"professional.created"` | `"professional.updated"` | `"block.created"` | `"block.deleted"` | `"customer.created"` | `"customer.updated"` | `"record.completed"` | `"conversation.handoff_requested"` | `"conversation.resolved"` | `"message.received"` | `"survey.responded"` | `"payment.created"` | `"payment.paid"` | `"payment.failed"` | `"payment.expired"` | `"payment.canceled"` | `"payment.refunded"` | `"payment.review_required"` | `"payment.disputed"` | `"invoice.issued"` | `"credit_note.issued"`)
    # - `"created_at"` [String] A moment in UTC, in ISO 8601.
    # - `"data"` [Hash, nil] ({Order} | {OrderSettings} | {Product} | {ProductDeleted} | {Booking} | {Service} | {Professional} | {Block} | {ClassSession} | {Enrollment} | {Membership} | {CheckIn} | {Customer} | {CustomerRecord} | {Conversation} | {Message} | {SurveyResponse} | {Payment} | {Invoice} | {WorkOrder} | {Asset} | {TableBill} | {TableReservation}) What the event is about as it is now, told apart by its `object`: an order, a location's order settings, a product, a booking, a service, a professional, a block, a class session, an enrollment, a membership, a check-in, a customer, a customer record, a conversation, a message, a survey response, a payment, an invoice, a work order, an asset, a table bill or a table reservation (a credit note is an invoice with `kind: credit_note`). Null when it no longer exists, except a removed block, which is sent as it was, and a deleted product, which is sent as its `id` with `deleted: true`.
    module Event; end

    # - `"object"` [String] (`"list"`)
    # - `"data"` [Array<Hash>] (each {Event})
    # - `"next_cursor"` [String, nil] Send it as `cursor` to read the next page. Null on the last page.
    module EventList; end

    # - `"id"` [String]
    # - `"external_id"` [String, nil]
    # - `"name"` [String, nil]
    # - `"phone"` [String, nil]
    module GiftCardBuyer; end

    # - `"id"` [String]
    # - `"object"` [String] (`"gift_card"`)
    # - `"location_id"` [String]
    # - `"code"` [String] What the holder types or shows when paying: send it as `discount_code` when quoting or creating an order, a booking or an enrollment. It pays up to its balance on top of the promotions, and what it does not use stays on it.
    # - `"state"` [String] (`"pending"` | `"active"` | `"used"` | `"expired"` | `"canceled"`) `pending` waits for its payment and works once it is paid; `used` has no balance left; `expired` passed `expires_at`; `canceled` was taken back by the business.
    # - `"value"` [Hash] ({Money}) What it was sold for.
    # - `"balance"` [Hash] ({Money}) What is left to spend.
    # - `"recipient_name"` [String, nil]
    # - `"message"` [String, nil]
    # - `"buyer"` [Hash, nil] ({GiftCardBuyer}) Who bought it. Null when that customer was deleted.
    # - `"operation_reference"` [String, nil] The sale, as payments name it.
    # - `"url"` [String] The card's page: its value, balance, code and QR, for whoever holds it.
    # - `"expires_at"` [String, nil]
    # - `"activated_at"` [String, nil]
    # - `"created_at"` [String] A moment in UTC, in ISO 8601.
    module GiftCard; end

    # - `"customer_id"` [String] Who buys it, who pays and who gets it on WhatsApp once paid: the customer's `id`, or `ext:` followed by your `external_id`.
    # - `"amount"` [Integer] What it is worth, in the currency's minor unit.
    # - `"recipient_name"` [String] (may be left out)
    # - `"message"` [String] (may be left out) Shown on the card's page.
    # - `"validity_months"` [Integer] (may be left out) Months it lasts, counted from its payment. Left out, it never expires.
    # - `"payment_method"` [String] (`"cash"` | `"bank_transfer"` | `"card"` | `"other"` | `"online"` | `"online_transfer"`) How it is paid. A way your system already collected (`cash`, `bank_transfer`, `card`, `other`) is written down as paid and the card works at once; with `online` or `online_transfer` Wonkka sends the customer the link and the card works once it is paid.
    module GiftCardCreate; end

    # - `"object"` [String] (`"list"`)
    # - `"data"` [Array<Hash>] (each {GiftCard})
    # - `"next_cursor"` [String, nil] Send it as `cursor` to read the next page. Null on the last page.
    module GiftCardList; end

    # - `"id"` [String]
    # - `"name"` [String]
    module HoursChangeProfessional; end

    # - `"day_of_week"` [Integer] The day of the week, from 0 (Sunday) to 6 (Saturday).
    # - `"start_time"` [String] When it opens, as `HH:MM` in the location's time zone.
    # - `"end_time"` [String] When it closes, as `HH:MM` in the location's time zone.
    module HoursChangeHoursItem; end

    # A week of hours the location, or one professional, keeps from one date until another, or for good, in place of the usual week (summer hours). On a date two of the same owner cover, the one that starts last holds. On the dates of one of the location's, professionals and units work only what it leaves open of their own hours.
    #
    # - `"id"` [String]
    # - `"object"` [String] (`"hours_change"`)
    # - `"location_id"` [String]
    # - `"scope"` [String] (`"location"` | `"professional"`) Whose hours it changes: the location's or one professional's.
    # - `"professional"` [Hash, nil] ({HoursChangeProfessional})
    # - `"starts_on"` [String] The first day it holds, as `YYYY-MM-DD` in the location's time zone.
    # - `"ends_on"` [String, nil]
    # - `"name"` [String, nil]
    # - `"hours"` [Array<Hash>] (each {HoursChangeHoursItem}) The week it keeps on those days, in place of the usual one. A day of the week with no stretch is closed.
    # - `"created_at"` [String] A moment in UTC, in ISO 8601.
    # - `"updated_at"` [String] A moment in UTC, in ISO 8601.
    module HoursChange; end

    # - `"day_of_week"` [Integer] The day of the week, from 0 (Sunday) to 6 (Saturday).
    # - `"start_time"` [String] When it opens, as `HH:MM` in the location's time zone.
    # - `"end_time"` [String] When it closes, as `HH:MM` in the location's time zone.
    module HoursChangeCreateHoursItem; end

    # - `"professional_id"` [String] (may be left out) This professional's hours, kept inside the location's usual week. Left out, the location's.
    # - `"starts_on"` [String] The first day it holds, as `YYYY-MM-DD`: today or later, in the location's time zone.
    # - `"ends_on"` [String, nil] (may be left out)
    # - `"name"` [String] (may be left out) A name for the team.
    # - `"hours"` [Array<Hash>] (each {HoursChangeCreateHoursItem}) The week it keeps on those days: at least one stretch, none overlapping another of its day. A day left out is closed.
    module HoursChangeCreate; end

    # - `"id"` [String]
    # - `"object"` [String] (`"hours_change"`)
    # - `"deleted"` [Boolean]
    module HoursChangeDeleted; end

    # - `"object"` [String] (`"list"`)
    # - `"data"` [Array<Hash>] (each {HoursChange})
    # - `"next_cursor"` [String, nil] Send it as `cursor` to read the next page. Null on the last page.
    module HoursChangeList; end

    # An electronic invoice or credit note the business issued for a payment.
    #
    # - `"id"` [String]
    # - `"object"` [String] (`"invoice"`)
    # - `"location_id"` [String]
    # - `"kind"` [String] (`"invoice"` | `"credit_note"`) An `invoice` for a payment, or a `credit_note` that takes back an invoice or part of it.
    # - `"letter"` [String, nil] The voucher's letter, as the tax agency classes it.
    # - `"number"` [String, nil] The sales point and the number, as the voucher prints.
    # - `"cae"` [String, nil] The authorization code the tax agency gave it.
    # - `"cae_expires_on"` [String, nil] The day the authorization code expires.
    # - `"issued_on"` [String, nil] The day the voucher is dated.
    # - `"amount"` [Hash] ({Money})
    # - `"payment_id"` [String, nil] The payment it invoices.
    # - `"customer_id"` [String, nil]
    # - `"credits_invoice_id"` [String, nil] For a credit note, the invoice it takes back.
    # - `"test"` [Boolean] Whether it was issued in the tax agency's test environment, with no fiscal value.
    # - `"url"` [String] The voucher's public page, as the customer opens it.
    # - `"pdf_url"` [String] The voucher as a PDF. Anyone with the link can open it.
    # - `"issued_at"` [String] When the tax agency authorized it.
    module Invoice; end

    # - `"object"` [String] (`"list"`)
    # - `"data"` [Array<Hash>] (each {Invoice})
    # - `"next_cursor"` [String, nil] Send it as `cursor` to read the next page. Null on the last page.
    module InvoiceList; end

    # - `"type"` [String] (`"order"` | `"booking"` | `"enrollment"` | `"membership"` | `"work_order"` | `"table_reservation"`)
    # - `"id"` [String]
    module LiveChargePays; end

    # - `"kind"` [String] (`"qr"` | `"link"` | `"cvu"`) `qr`: show `qr_payload` as a QR; `link`: a page to open, or to show as a QR; `cvu`: the business's CVU at Cresium.
    # - `"qr_payload"` [String, nil] What the QR encodes, for `qr`.
    # - `"url"` [String, nil] The page, for `link`.
    # - `"account"` [String, nil] The CVU, for `cvu`.
    # - `"alias"` [String, nil] The CVU's alias.
    # - `"holder"` [String, nil] Who the account belongs to: the business.
    module LiveChargeInstrument; end

    # Money the team asks for in front of the buyer, which a provider collects while they wait: a QR, a CVU or a card link.
    #
    # - `"id"` [String] The charge's payment: the same `id` reads it in `GET /payments/{id}`.
    # - `"object"` [String] (`"live_charge"`)
    # - `"location_id"` [String]
    # - `"status"` [String] (`"waiting"` | `"confirming"` | `"paid"` | `"failed"` | `"expired"` | `"canceled"` | `"review"`) `waiting` for the buyer to pay; `confirming`: the provider took the money and is confirming it; `paid`; `failed`, `expired` and `canceled` collected nothing; `review` waits for the team (a second payment, an answer that was lost).
    # - `"way"` [String] (`"qr"` | `"cvu"` | `"card"`)
    # - `"amount"` [Hash] ({Money})
    # - `"pays"` [Hash, nil] ({LiveChargePays}) What it charges for.
    # - `"expires_at"` [String, nil] When the provider stops offering it. Null where it has no window.
    # - `"instrument"` [Hash, nil] ({LiveChargeInstrument}) What the buyer pays with. Only the answer that starts the charge carries it (and its replay with the same `Idempotency-Key`): keep it to show it. Null when reading the charge again.
    module LiveCharge; end

    # What to charge now, when it is a part of what is owed. Left out, everything it still owes.
    #
    # - `"amount"` [Integer]
    # - `"currency"` [String]
    module LiveChargeCreateAmount; end

    # - `"order_id"` [String] (may be left out) The order: its `id`, or `ext:` followed by your `external_id` to ask payment for.
    # - `"booking_id"` [String] (may be left out) The booking: its `id`, or `ext:` followed by your `external_id` to ask payment for.
    # - `"enrollment_id"` [String] (may be left out) The enrollment, by its `id` to ask payment for.
    # - `"work_order_id"` [String] (may be left out) The work order, by its `id` to ask payment for.
    # - `"membership_id"` [String] (may be left out) The membership whose waiting fee to charge, by its `id`.
    # - `"way"` [String] (`"qr"` | `"cvu"` | `"card"`) How the buyer pays: `qr`, a Mercado Pago QR for the exact amount, which any wallet scans; `cvu`, a transfer to the business's CVU at Cresium; `card`, a Mercado Pago checkout the buyer opens. Only the ways the location has connected are taken.
    # - `"amount"` [Hash] ({LiveChargeCreateAmount}; may be left out) What to charge now, when it is a part of what is owed. Left out, everything it still owes.
    module LiveChargeCreate; end

    # - `"latitude"` [Float]
    # - `"longitude"` [Float]
    module LocationCoordinates; end

    # A place the business sells or works from.
    #
    # - `"id"` [String]
    # - `"object"` [String] (`"location"`)
    # - `"name"` [String]
    # - `"address"` [String, nil]
    # - `"timezone"` [String] IANA time zone of the location.
    # - `"coordinates"` [Hash, nil] ({LocationCoordinates}) Where the location is on the map. Null when the business did not pick its address from the map.
    # - `"payment_methods"` [Array<String>] (each `"online"` | `"online_transfer"` | `"bank_transfer"` | `"cash"`) The ways a customer can pay ahead here, as a write takes them in `payment_method`. `online` is a Mercado Pago checkout, `online_transfer` a bank transfer Wonkka confirms by itself, `bank_transfer` a transfer the team confirms, and `cash` an order paid when it is picked up or delivered. Empty when nothing is paid ahead.
    # - `"payment_window_minutes"` [Integer, nil] How long a customer has to pay ahead for a booking, a class or an order before what was held for them is freed. Null when the location does not collect payments.
    # - `"modules"` [Array<String>] (each `"reservations"` | `"rentals"` | `"classes"` | `"memberships"` | `"access"` | `"commerce"` | `"counter"` | `"dining"` | `"work_orders"` | `"records"` | `"payments"` | `"staff"` | `"resources"` | `"analytics"` | `"advanced_catalog"` | `"satisfaction_surveys"` | `"automatic_printing"` | `"electronic_invoicing"`) What the location has switched on that the owner's plan includes. An endpoint of a module that is off here answers with its `*.not_enabled` error.
    # - `"created_at"` [String] A moment in UTC, in ISO 8601.
    module Location; end

    # - `"object"` [String] (`"list"`)
    # - `"data"` [Array<Hash>] (each {Location})
    # - `"next_cursor"` [String, nil] Send it as `cursor` to read the next page. Null on the last page.
    module LocationList; end

    # What a full card gives, as a personal code.
    #
    # - `"type"` [String] (`"free_item"` | `"percentage"` | `"fixed"`) `free_item` gives `units` of what it covers free; `percentage` and `fixed` take a share or an amount off.
    # - `"units"` [Integer, nil]
    # - `"percent"` [Float, nil]
    # - `"amount"` [Hash, nil] ({Money})
    module LoyaltyProgramReward; end

    # - `"id"` [String]
    # - `"object"` [String] (`"loyalty_program"`)
    # - `"location_id"` [String]
    # - `"name"` [String]
    # - `"status"` [String] (`"active"` | `"paused"`) `paused` keeps the rewards already earned but counts no new visits. Archived cards are not listed.
    # - `"stamps_required"` [Integer] Visits that fill the card and earn its reward.
    # - `"reward"` [Hash] ({LoyaltyProgramReward}) What a full card gives, as a personal code.
    # - `"customers_with_stamps"` [Integer]
    # - `"rewards_available"` [Integer] Rewards earned and not used yet.
    # - `"rewards_redeemed"` [Integer]
    module LoyaltyProgram; end

    # - `"object"` [String] (`"list"`)
    # - `"data"` [Array<Hash>] (each {LoyaltyProgram})
    # - `"next_cursor"` [String, nil] Send it as `cursor` to read the next page. Null on the last page.
    module LoyaltyProgramList; end

    # - `"id"` [String]
    # - `"external_id"` [String, nil]
    # - `"name"` [String, nil]
    # - `"phone"` [String, nil]
    module MembershipCustomer; end

    # - `"id"` [String]
    # - `"name"` [String]
    module MembershipPlan; end

    # How often the plan is paid: every `count` `unit`s.
    #
    # - `"unit"` [String] (`"day"` | `"week"` | `"month"` | `"year"`)
    # - `"count"` [Integer]
    module MembershipInterval; end

    # - `"status"` [String] (`"active"` | `"retrying"` | `"failed"`) `active`: Mercado Pago charges every period by itself. `retrying`: the period's charge was refused and Mercado Pago tries again. `failed`: it ran out of tries, so that period went out as a payment link; the next one is charged as usual.
    # - `"next_charge_at"` [String, nil] When Mercado Pago charges next.
    module MembershipAutomaticDebit; end

    # - `"id"` [String]
    # - `"name"` [String]
    module MembershipFixedSlotsItemService; end

    # - `"schedule_id"` [String] The weekly schedule, from `GET /class-schedules`.
    # - `"weekday"` [Integer] From 0 (Sunday) to 6 (Saturday).
    # - `"start_time"` [String]
    # - `"service"` [Hash] ({MembershipFixedSlotsItemService})
    module MembershipFixedSlotsItem; end

    # - `"name"` [String]
    module MembershipMakeupsItemService; end

    # - `"class_session_id"` [String] The class they missed: one they skipped, or one the business closed or cancelled. Send it as `makeup_of_class_session_id` when enrolling them in another.
    # - `"service"` [Hash] ({MembershipMakeupsItemService})
    # - `"starts_at"` [String] A moment in UTC, in ISO 8601.
    # - `"makeup_until"` [String] They have to take another class before then.
    module MembershipMakeupsItem; end

    # - `"name"` [String]
    # - `"kind"` [String] (`"service"` | `"access"`)
    # - `"service_id"` [String, nil]
    # - `"granted"` [Integer, nil] Uses given for the stretch. Null is unlimited.
    # - `"used"` [Integer]
    # - `"starts_at"` [String] A moment in UTC, in ISO 8601.
    # - `"ends_at"` [String] A moment in UTC, in ISO 8601.
    module MembershipBenefitsItem; end

    # A customer's membership: the plan they pay and how it stands.
    #
    # - `"id"` [String]
    # - `"object"` [String] (`"membership"`)
    # - `"location_id"` [String]
    # - `"status"` [String] (`"active"` | `"past_due"` | `"paused"` | `"canceled"` | `"expired"`) `active` has its fee paid or, once `current_period_end` passed, is still inside the plan's days to pay (`standing` reads `owing`); `past_due` owes a fee: its days to pay ran out, or the member joined with a first fee still to pay online; `paused` is on hold; `canceled` and `expired` ended. Only an `active` membership whose paid period has not ended opens the door: the days to pay are for paying, and let nobody in.
    # - `"customer"` [Hash] ({MembershipCustomer})
    # - `"plan"` [Hash, nil] ({MembershipPlan}) The plan the member is on. Null when it was deleted.
    # - `"type"` [String] (`"recurring"` | `"pack"`) `pack` is a pack bought once: it never renews, is not paused and ends when it expires or its benefits run out. A customer may hold several.
    # - `"price"` [Hash] ({Money}) What the member pays each period.
    # - `"interval"` [Hash] ({MembershipInterval}) How often the plan is paid: every `count` `unit`s.
    # - `"current_period_start"` [String] A moment in UTC, in ISO 8601.
    # - `"current_period_end"` [String] Until when what was paid lasts.
    # - `"standing"` [String] (`"current"` | `"expiring"` | `"owing"` | `"expired"` | `"pending"` | `"inactive"`) Where the member stands with their fee, as the panel shows it. `current`: paid, more than a week left. `expiring`: paid, ends within a week. `owing`: the period ended and its fee can still be paid on time. `expired`: past the days to pay. `pending`: joined with a first fee still to pay online. `inactive`: paused or ended.
    # - `"pay_until"` [String] The end of the last day the next fee can be paid on time: `current_period_end` plus the plan's days to pay.
    # - `"amount_due"` [Hash] ({Money}) The fee the member owes right now, without the late fee: a fee waiting to be paid, or the period after the one that ended. Zero when nothing is owed.
    # - `"late_fee"` [Hash] ({Money}) What paying `amount_due` today adds for being late, by the plan's `late_fees`. Zero when it is on time.
    # - `"payment_url"` [String, nil] Where the customer pays the fee online, while a payment link is open. Null otherwise.
    # - `"billing_day"` [Integer, nil] The day of the month the plan is paid on. Null when the member pays on the day they joined.
    # - `"last_visit_at"` [String, nil] The member's latest check-in at the location. Null when they never came in.
    # - `"automatic_debit"` [Hash, nil] ({MembershipAutomaticDebit}) The member's automatic debit, when the business's Mercado Pago charges them every period. Null when they pay each fee from a reminder or by hand. A fee registered another way (`POST /memberships/{id}/renew`, or the team at the desk) ends the automatic debit too.
    # - `"fixed_slots"` [Array<Hash>] (each {MembershipFixedSlotsItem}) The class days and times the member keeps every week. Each paid period seats them in those classes, covered by the plan.
    # - `"makeups"` [Array<Hash>] (each {MembershipMakeupsItem}) Classes of their fixed schedule the member missed and can still make up: the ones they skipped, and the ones the business closed or cancelled.
    # - `"benefits"` [Array<Hash>] (each {MembershipBenefitsItem}) What the plan gives the member right now and how much of it was used: one entry per benefit, for the period or the week that is running.
    # - `"paused_at"` [String, nil] Since when it is on hold. While the status is still `active`, a pause booked for that moment: the end of the paid period, on a plan that pauses that way. Null when there is no pause.
    # - `"pause_reason"` [String, nil] Why it was paused, in the words of whoever paused it. Null when none was given, and when there is no pause.
    # - `"resumes_on"` [String, nil] The day the member plans to be back, as `YYYY-MM-DD` in the location's time zone: Wonkka resumes the membership that day. When that day finds no paid time left to come back to, the membership stays paused and this goes back to null: renew it instead. Null when the pause has no end set.
    # - `"canceled_at"` [String, nil]
    # - `"created_at"` [String] A moment in UTC, in ISO 8601.
    # - `"updated_at"` [String] A moment in UTC, in ISO 8601.
    module Membership; end

    # - `"kind"` [String] (`"service"` | `"access"`) Which benefit of the plan: one that covers a `service`, or its visits (`access`).
    # - `"service_id"` [String] (may be left out) With `service`, the service the benefit covers.
    # - `"used"` [Integer] How many uses the member had in the week or period that is running, what Wonkka booked included. It cannot go under what Wonkka booked nor over what the plan gives.
    module MembershipBenefitAdjust; end

    # - `"reason"` [String] (may be left out) Why it ends. Kept with the cancellation; the team reads it.
    module MembershipCancel; end

    # - `"kind"` [String] (`"percentage"` | `"fixed_amount"`)
    # - `"percentage"` [Float, nil] For `percentage`.
    # - `"amount_off"` [Hash, nil] ({Money}) For `fixed_amount`, in the business's currency. Null when it has no amount in it.
    module MembershipCouponDiscount; end

    # A coupon the business created for its members' renewal fees. Not an order's discount code.
    #
    # - `"id"` [String]
    # - `"object"` [String] (`"membership_coupon"`)
    # - `"code"` [String]
    # - `"name"` [String]
    # - `"description"` [String, nil]
    # - `"discount"` [Hash] ({MembershipCouponDiscount})
    # - `"cycles"` [Integer, nil] How many charges it discounts. Null for every one.
    # - `"expires_on"` [String, nil] The last day it can be used, as `YYYY-MM-DD`.
    # - `"max_uses"` [Integer, nil]
    # - `"uses"` [Integer]
    # - `"status"` [String] (`"active"` | `"expired"` | `"used_up"` | `"archived"`)
    # - `"created_at"` [String, nil]
    module MembershipCoupon; end

    # - `"object"` [String] (`"list"`)
    # - `"data"` [Array<Hash>] (each {MembershipCoupon})
    # - `"next_cursor"` [String, nil] Send it as `cursor` to read the next page. Null on the last page.
    module MembershipCouponList; end

    # - `"kind"` [String] (`"percentage"` | `"fixed_amount"`)
    # - `"percentage"` [Float, nil] For `percentage`.
    # - `"amount_off"` [Hash, nil] ({Money}) For `fixed_amount`, in the business's currency. Null when it has no amount in it.
    module MembershipCouponPreviewDiscount; end

    # What a coupon would do to a member's coming charges.
    #
    # - `"object"` [String] (`"membership_coupon_preview"`)
    # - `"code"` [String]
    # - `"name"` [String]
    # - `"discount"` [Hash] ({MembershipCouponPreviewDiscount})
    # - `"cycles"` [Integer, nil]
    # - `"fee"` [Hash] ({Money}) Each charge before the coupon.
    # - `"discounted_fee"` [Hash] ({Money}) Each charge with it.
    # - `"starts_at"` [String, nil] The first charge it would discount.
    # - `"ends_at"` [String, nil] The last one. Null when it lasts forever.
    module MembershipCouponPreview; end

    # - `"code"` [String] The coupon's code, as the business created it in Cobros. Case and spaces do not matter.
    module MembershipCouponPreviewRequest; end

    # - `"code"` [String, nil] The coupon's code, as the business created it in Cobros. Null takes the coupon off.
    module MembershipCouponSet; end

    # - `"code"` [String]
    # - `"kind"` [String] (`"percentage"` | `"fixed_amount"`)
    # - `"percentage"` [Float, nil] For `percentage`.
    # - `"amount_off"` [Hash, nil] ({Money}) For `fixed_amount`, in the business's currency. Null when it has no amount in it.
    # - `"cycles_total"` [Integer, nil]
    # - `"cycles_remaining"` [Integer, nil]
    module MembershipCouponStateCoupon; end

    # The coupon on a membership.
    #
    # - `"object"` [String] (`"membership_coupon_state"`)
    # - `"membership_id"` [String]
    # - `"available"` [Boolean] Whether the membership can take a coupon: one that ended cannot.
    # - `"fee"` [Hash, nil] ({Money}) The fee before the coupon.
    # - `"next_charge_at"` [String, nil] When the next fee is due: the first a new coupon discounts.
    # - `"ends_at"` [String, nil] The last fee the coupon discounts. Null while it lasts forever, and without a coupon.
    # - `"coupon"` [Hash, nil] ({MembershipCouponStateCoupon}) The coupon on it. Null when it has none.
    module MembershipCouponState; end

    # - `"schedule_id"` [String] The weekly schedule, from `GET /class-schedules`.
    # - `"weekday"` [Integer] One of the schedule's days, from 0 (Sunday) to 6 (Saturday).
    module MembershipCreateScheduleItem; end

    # - `"customer_id"` [String] Who becomes a member: the customer's `id`, or `ext:` followed by your `external_id`. Create the customer first with `PUT /customers/{id}`.
    # - `"plan_id"` [String] The plan, from `GET /membership-plans`.
    # - `"payment_method"` [String] (`"cash"` | `"bank_transfer"` | `"card"` | `"other"` | `"online"` | `"online_transfer"`) How the first period is paid. `cash`, `bank_transfer`, `card` and `other`: your system already collected it, and Wonkka writes the payment down and starts the membership as `active`. `online`: Wonkka sends the customer a payment link on WhatsApp, and the membership is `past_due` until they pay. `online_transfer` does the same with a transfer to the business's account at Cresium, which Wonkka confirms by itself. Where the location collects online with Mercado Pago and the plan renews by months or years, paying that first fee also starts the automatic debit: Mercado Pago charges each following period by itself.
    # - `"starts_on"` [String] (may be left out) The first day of the period paid, as `YYYY-MM-DD` in the location's time zone. Left out, today. The period lasts one interval of the plan, or runs to the plan's billing day when it has one.
    # - `"document"` [String] (may be left out) The customer's document number, for a plan that asks for one (`requires_document`). Saved to the customer only when their profile has none.
    # - `"current_period_end"` [String] (may be left out) For a member who already pays the business, brought over from another system: the last day they paid for, as `YYYY-MM-DD` in the location's time zone. The membership starts `active` through that day, no payment is written down and the customer gets no message; renewals run from there. Not with `payment_method: online` or `online_transfer`, and `starts_on` is not read.
    # - `"schedule"` [Array<Hash>] (each {MembershipCreateScheduleItem}; may be left out) The class days and times the member keeps, saved with the fee so they are seated at once. A time that filled up meanwhile leaves the schedule unsaved and the membership in: read `fixed_slots` and set it again with `PUT /memberships/{id}/schedule`.
    module MembershipCreate; end

    # - `"object"` [String] (`"list"`)
    # - `"data"` [Array<Hash>] (each {Membership})
    # - `"next_cursor"` [String, nil] Send it as `cursor` to read the next page. Null on the last page.
    module MembershipList; end

    # - `"reason"` [String] (may be left out) Why it is paused. Kept with the pause; the team reads it.
    # - `"resumes_on"` [String] (may be left out) The day the member plans to be back, as `YYYY-MM-DD` in the location's time zone, after today. Wonkka resumes the membership that day. Left out, it stays paused until it is resumed.
    module MembershipPause; end

    # - `"object"` [String] (`"list"`)
    # - `"data"` [Array<Hash>] (each {MembershipPlan})
    # - `"next_cursor"` [String, nil] Send it as `cursor` to read the next page. Null on the last page.
    module MembershipPlanList; end

    # - `"payment_method"` [String] (`"cash"` | `"bank_transfer"` | `"card"` | `"other"` | `"online"` | `"online_transfer"`) How the fee is paid. `cash`, `bank_transfer`, `card` and `other`: your system already collected it, and Wonkka writes the payment down and extends the membership. `online`: Wonkka sends the customer a payment link on WhatsApp, and the period is extended when they pay. `online_transfer` does the same with a transfer to the business's account at Cresium, which Wonkka confirms by itself. A membership on automatic debit is charged by Mercado Pago each period: renewing it here ends that debit, and an `online` fee paid on Mercado Pago starts a new one.
    # - `"waive_late_fee"` [Boolean] (may be left out) Whether this fee is let off the plan's late fee. Left out, a fee paid late adds it.
    module MembershipRenew; end

    # - `"schedule_id"` [String] The weekly schedule, from `GET /class-schedules`.
    # - `"weekday"` [Integer] One of the schedule's days, from 0 (Sunday) to 6 (Saturday).
    module MembershipScheduleSlotsItem; end

    # - `"slots"` [Array<Hash>] (each {MembershipScheduleSlotsItem}) Every day and time the member keeps after this request. Empty drops them all.
    module MembershipSchedule; end

    # - `"kind"` [String] (`"audio"` | `"document"` | `"image"` | `"video"`)
    # - `"mime_type"` [String, nil]
    # - `"filename"` [String, nil]
    # - `"url"` [String] The link the panel opens the file with. It answers a member of the team signed in to Wonkka, not an API key.
    module MessageMedia; end

    # One WhatsApp message of a conversation.
    #
    # - `"id"` [String]
    # - `"object"` [String] (`"message"`)
    # - `"conversation_id"` [String]
    # - `"direction"` [String] (`"inbound"` | `"outbound"`) `inbound` came from the customer, `outbound` went to them.
    # - `"sender"` [String] (`"customer"` | `"assistant"` | `"team"`) Who wrote it.
    # - `"author"` [String, nil] The person of the team who wrote it, when one did from the panel.
    # - `"type"` [String] WhatsApp's kind of message: `text`, `image`, `audio`, `video`, `document`, `interactive`, `template`, `reaction` and others.
    # - `"text"` [String] What it says, as the panel shows it: the text, a media file's caption, a reaction's emoji. Empty for media sent alone.
    # - `"media"` [Hash, nil] ({MessageMedia}) The file it carries. Null for a text.
    # - `"status"` [String, nil] How far it got, as WhatsApp reports it: `received` for an inbound one; `accepted`, `sent`, `delivered`, `read` or `failed` for an outbound one.
    # - `"created_at"` [String] A moment in UTC, in ISO 8601.
    module Message; end

    # - `"object"` [String] (`"list"`)
    # - `"data"` [Array<Hash>] (each {Message})
    # - `"next_cursor"` [String, nil] Send it as `cursor` to read the next page. Null on the last page.
    module MessageList; end

    # - `"text"` [String] What to tell the customer, as plain text.
    module MessageSend; end

    # An amount of money.
    #
    # - `"amount"` [Integer] The amount in the currency's minor unit, as an integer: 140000 is 1,400.00.
    # - `"currency"` [String] ISO 4217 currency code.
    module Money; end

    # Whether an answer of a product option can be ordered now.
    #
    # - `"id"` [String]
    # - `"object"` [String] (`"option_answer"`)
    # - `"option_id"` [String] The option the answer belongs to.
    # - `"label"` [String]
    # - `"available"` [Boolean]
    module OptionAnswerAvailability; end

    # - `"object"` [String] (`"list"`)
    # - `"data"` [Array<Hash>] (each {OptionAnswerAvailability})
    # - `"next_cursor"` [String, nil] Send it as `cursor` to read the next page. Null on the last page.
    module OptionAnswerAvailabilityList; end

    # - `"id"` [String] The answer's `id`, as the product's `options` list it.
    # - `"available"` [Boolean] `false` marks it sold out: no order takes it, on WhatsApp, in the panel or here, until it is `true` again.
    module OptionAnswerAvailabilityRequestAnswersItem; end

    # - `"answers"` [Array<Hash>] (each {OptionAnswerAvailabilityRequestAnswersItem})
    module OptionAnswerAvailabilityRequest; end

    # - `"latitude"` [Float]
    # - `"longitude"` [Float]
    module OrderFulfillmentCoordinates; end

    # - `"slot_id"` [String] The delivery slot it was placed in.
    # - `"name"` [String]
    # - `"starts_at"` [String] A moment in UTC, in ISO 8601.
    # - `"ends_at"` [String] A moment in UTC, in ISO 8601.
    module OrderFulfillmentDeliveryWindow; end

    # - `"mode"` [String] (`"pickup"` | `"delivery"` | `"shipping"` | `"dine_in"`) How it reaches the customer; `dine_in` is eaten at a table of the location.
    # - `"status"` [String] (`"pending"` | `"accepted"` | `"preparing"` | `"ready"` | `"delivering"` | `"delivered"` | `"canceled"`) Where the order is on its way to the customer.
    # - `"scheduled_for"` [String, nil] When the customer asked for it; null is as soon as possible.
    # - `"address"` [String, nil]
    # - `"coordinates"` [Hash, nil] ({OrderFulfillmentCoordinates}) Where it goes on the map, when the customer shared their location on WhatsApp. Null when only an address was written.
    # - `"notes"` [String, nil] Floor, apartment and what the courier needs to know.
    # - `"delivery_window"` [Hash, nil] ({OrderFulfillmentDeliveryWindow}) The window the delivery goes in, for a business that delivers at set times. Null for any other order.
    module OrderFulfillment; end

    # - `"id"` [String]
    # - `"external_id"` [String, nil]
    # - `"name"` [String, nil]
    # - `"phone"` [String, nil]
    module OrderCustomer; end

    # - `"answer_id"` [String, nil] The answer of the product's option. Null when the business deleted it since.
    # - `"question"` [String] What was asked, as it read when the order was placed.
    # - `"answer"` [String] What was answered, as it read then.
    # - `"quantity"` [Integer] How many units of the line took it.
    # - `"surcharge"` [Hash] ({Money}) What it added to each unit, already inside `unit_price`.
    module OrderItemsItemAnswersItem; end

    # - `"product_id"` [String]
    # - `"external_id"` [String, nil]
    # - `"name"` [String]
    # - `"quantity"` [Integer] Units the whole line delivers of it.
    module OrderItemsItemComponentsItem; end

    # - `"id"` [String]
    # - `"product_id"` [String, nil]
    # - `"external_id"` [String, nil] Your code for the product, as it is now.
    # - `"parent_item_id"` [String, nil] The item whose answer added this product to the order. Null for a product the customer ordered.
    # - `"name"` [String] The product's name when the order was placed.
    # - `"quantity"` [Integer]
    # - `"list_unit_price"` [Hash] ({Money}) What a unit costs for the way the order is paid, before any discount.
    # - `"unit_price"` [Hash] ({Money})
    # - `"discount"` [Hash] ({Money}) What a promotion or the discount code took off the line. `total` already has it taken off.
    # - `"total"` [Hash] ({Money})
    # - `"notes"` [String, nil]
    # - `"answers"` [Array<Hash>] (each {OrderItemsItemAnswersItem}) What the line answered to the product's options. A product an answer added is an item of its own.
    # - `"components"` [Array<Hash>] (each {OrderItemsItemComponentsItem}) What a bundle delivers: the products inside it, which carry no price of their own. Empty for any other product.
    module OrderItemsItem; end

    # - `"id"` [String, nil]
    # - `"name"` [String] As the promotion read when the order was priced.
    # - `"amount"` [Hash] ({Money}) What it took off the order.
    module OrderPromotionsItem; end

    # - `"id"` [String]
    # - `"name"` [String]
    module OrderDiningTable; end

    # - `"table"` [Hash, nil] ({OrderDiningTable}) The table it is taken to. Null until they sit down, and on a bill at no table.
    # - `"bill_id"` [String, nil] The table bill it is on. Null until they sit down.
    # - `"reservation_id"` [String, nil] The table reservation it was ordered ahead for.
    module OrderDining; end

    # Products a customer ordered.
    #
    # - `"id"` [String]
    # - `"object"` [String] (`"order"`)
    # - `"reference"` [String] The order's number, as the business and the customer read it.
    # - `"external_id"` [String, nil] Your own id for it, when your system created it through the API.
    # - `"location_id"` [String]
    # - `"status"` [String] (`"pending_payment"` | `"confirmed"` | `"completed"` | `"canceled"` | `"expired"`) `pending_payment` waits for the customer to pay; `confirmed` is an order to prepare; `completed` was delivered; `canceled` and `expired` will not happen.
    # - `"fulfillment"` [Hash] ({OrderFulfillment})
    # - `"customer"` [Hash, nil] ({OrderCustomer})
    # - `"items"` [Array<Hash>] (each {OrderItemsItem})
    # - `"subtotal"` [Hash] ({Money})
    # - `"discount"` [Hash] ({Money})
    # - `"discount_code"` [String, nil] The discount code the order was priced with. Null when none was used, or when promotions saved more: they never add up.
    # - `"promotions"` [Array<Hash>] (each {OrderPromotionsItem}) The promotions behind `discount`. Empty when a code or nothing applied.
    # - `"delivery_fee"` [Hash] ({Money})
    # - `"total"` [Hash] ({Money})
    # - `"paid"` [Hash] ({Money}) What the business collected and still keeps, online or by hand: everything collected less `refunded`.
    # - `"refunded"` [Hash] ({Money}) What was given back to the customer, of what they had paid.
    # - `"balance"` [Hash] ({Money}) What is still owed: `total` less everything collected, which is `paid` plus `refunded`, and never below 0. A refund does not reopen the debt: paid in full and then refunded in full, it reads `paid` 0, `refunded` the total and `balance` 0.
    # - `"payment_method"` [String, nil] (`"online"` | `"online_transfer"` | `"bank_transfer"` | `"cash"`) How the customer chose to pay. `cash` is paid when the order is picked up or delivered.
    # - `"notes"` [String, nil]
    # - `"source"` [String] (`"whatsapp"` | `"dashboard"` | `"counter"` | `"import"` | `"api"` | `"system"`) Where the order came from: WhatsApp, the panel (`dashboard`), the in-store counter, an import, this API or Wonkka itself.
    # - `"dining"` [Hash, nil] ({OrderDining}) Where it is eaten, for a `dine_in` order. Null for any other.
    # - `"created_at"` [String] A moment in UTC, in ISO 8601.
    # - `"updated_at"` [String] A moment in UTC, in ISO 8601.
    # - `"confirmed_at"` [String, nil]
    # - `"accepted_at"` [String, nil] When the business took the order to prepare it.
    # - `"ready_at"` [String, nil] When it was ready to be picked up or sent.
    # - `"delivered_at"` [String, nil] When it was handed to the customer.
    # - `"canceled_at"` [String, nil]
    # - `"cancellation_reason"` [String, nil] Why the business cancelled it, as the customer was told. Null for an order that is not cancelled, or that the customer cancelled.
    # - `"completed_at"` [String, nil]
    module Order; end

    # - `"reason"` [String] Why it was cancelled. The customer is told this reason.
    # - `"notify_customer"` [Boolean] (may be left out) Whether the customer is told on WhatsApp. Left out, they are.
    module OrderCancel; end

    # What a change did to an order and to what it owes.
    #
    # - `"object"` [String] (`"order_change"`)
    # - `"changed"` [Boolean] `false` when the request left the order as it was: nothing was written and nobody was told.
    # - `"repriced"` [Boolean] Whether its lines or its delivery fee were priced again. A new address or new notes alone change no price.
    # - `"previous_total"` [Hash] ({Money}) What the order added up to before the change.
    # - `"total"` [Hash] ({Money})
    # - `"paid"` [Hash] ({Money}) What was already collected for the order.
    # - `"outstanding"` [Hash] ({Money}) What is still owed after the change. A higher total leaves more owed; nothing is charged by this call.
    # - `"overpaid"` [Hash] ({Money}) What was collected over the new total. It is not refunded by this call: the team decides and refunds it from the panel.
    # - `"payment_request"` [String] (`"none"` | `"unchanged"` | `"replaced"` | `"failed"`) What the change did to the order's payment request. `none`: no request was payable. `unchanged`: one is, and the total did not move. `replaced`: the request for the previous total was called off (its link no longer works) and the order was asked for again for the new total; the customer is sent the new link. `failed`: the previous request was called off and the change was saved, but the new link could not be created, so the order has no payment request: ask for it again or record the payment.
    # - `"checkout_url"` [String, nil] Where the customer pays the new request, when `payment_request` is `replaced` and it was asked for online. Null otherwise.
    # - `"customer_notified"` [Boolean] Whether the customer was told of the change on WhatsApp: a message with what the order has now, its total and, when it moved, where it goes. `false` when nothing changed, when `notify_customer` was `false`, when the business turned that message off, when the customer has no WhatsApp the business can write to or asked not to be written to, or when their last message to the business is more than 24 hours old.
    # - `"order"` [Hash] ({Order})
    module OrderChange; end

    # - `"answer_id"` [String] The `id` of an answer of one of the product's `options`.
    # - `"quantity"` [Integer] (may be left out) How many units of the line take it. Left out, all of them.
    module OrderCreateItemsItemAnswersItem; end

    # - `"product_id"` [String] The product's `id`, or `ext:` followed by your `external_id`.
    # - `"quantity"` [Integer]
    # - `"notes"` [String] (may be left out)
    # - `"answers"` [Array<Hash>] (each {OrderCreateItemsItemAnswersItem}; may be left out) The answers to the product's `options`. An option left unanswered takes its default; a required one without a default must be answered.
    module OrderCreateItemsItem; end

    # - `"mode"` [String] (`"pickup"` | `"delivery"` | `"shipping"`; may be left out) How it reaches the customer. Left out, the way the business uses by default.
    # - `"address"` [String] (may be left out) Where it goes; required for a delivery or a shipment.
    # - `"notes"` [String] (may be left out) Floor, apartment and what the courier needs to know.
    # - `"scheduled_for"` [String] (may be left out) When the customer wants it, in UTC. Left out, as soon as possible.
    # - `"delivery_zone_id"` [String] (may be left out) The delivery zone the address is in, from `GET /delivery-options`. It can set the delivery fee. Only for a delivery.
    # - `"delivery_slot_id"` [String] (may be left out) The delivery slot the customer picked, from `GET /delivery-options`. Required for a delivery when the business delivers at set times; it takes the place of `scheduled_for`.
    # - `"delivery_date"` [String] (may be left out) The day the slot is taken on, as `YYYY-MM-DD` in the location's time zone. Left out, today when the business only takes orders for the same day.
    module OrderCreateFulfillment; end

    # - `"external_id"` [String] (may be left out) Your own id for the order. Sending the same one again creates nothing new and answers with the order already placed, so a retry is safe. An id another kind of record holds, or a record outside the key's location, is refused with `request.invalid` on `external_id`; so is the same id sent for a different customer by a key without `orders:read`.
    # - `"customer_id"` [String] Who orders: the customer's `id`, or `ext:` followed by your `external_id`. Create the customer first with `PUT /customers/{id}`.
    # - `"items"` [Array<Hash>] (each {OrderCreateItemsItem})
    # - `"fulfillment"` [Hash] ({OrderCreateFulfillment}; may be left out)
    # - `"payment_method"` [String] (`"online"` | `"online_transfer"` | `"bank_transfer"` | `"cash"`; may be left out) How the customer will pay, among the ways the business takes. Left out, the only way it takes; with several, one is required.
    # - `"discount_code"` [String] (may be left out)
    # - `"notes"` [String] (may be left out)
    # - `"notify_customer"` [Boolean] (may be left out) Whether the customer is told on WhatsApp that the order was received. Left out, they are. An order that has to be paid ahead asks for its payment either way.
    # - `"override_rules"` [Boolean] (may be left out) For a point of sale the team operates: `true` takes the order as the team would at the counter, even while intake is paused or under the minimum. Left out, `false`: the order is the customer's own, and those two rules refuse it with `order.rejected`. Every other rule (prices, stock, opening hours, what is paid ahead) applies either way.
    module OrderCreate; end

    # - `"minutes"` [Integer] How much later than it was promised.
    # - `"reason"` [String] Why it runs late. The customer is told this reason.
    module OrderDelay; end

    # - `"object"` [String] (`"list"`)
    # - `"data"` [Array<Hash>] (each {Order})
    # - `"next_cursor"` [String, nil] Send it as `cursor` to read the next page. Null on the last page.
    module OrderList; end

    # What was collected. Left out, it is everything the order still owes.
    #
    # - `"amount"` [Integer]
    # - `"currency"` [String]
    module OrderPaymentAmount; end

    # - `"method"` [String] (`"cash"` | `"bank_transfer"` | `"card"` | `"other"`) How the customer paid.
    # - `"amount"` [Hash] ({OrderPaymentAmount}; may be left out) What was collected. Left out, it is everything the order still owes.
    # - `"external_id"` [String] (may be left out) Your id for the payment. Sending the same one again records nothing new, so a retry is safe.
    # - `"note"` [String] (may be left out)
    # - `"notify_customer"` [Boolean] (may be left out) Whether the customer gets the receipt on WhatsApp. Left out, the business's own rule decides.
    module OrderPayment; end

    # - `"status"` [String] (`"pending"` | `"accepted"` | `"preparing"` | `"ready"` | `"delivering"` | `"delivered"`) The step the order reached. Orders only move forward; `delivering` is for deliveries alone, and `pending` is only where an `undo` goes back to.
    # - `"undo"` [Boolean] (may be left out) `true` takes back the last move made by mistake: `status` is then the step the order was at before it. It only works for a moment, until the customer is told about the move, and tells them nothing.
    # - `"notify_customer"` [Boolean] (may be left out) Whether the customer is told on WhatsApp. Left out, they are. A move made without telling them cannot be taken back with `undo`.
    module OrderProgress; end

    # - `"mode"` [String] (`"pickup"` | `"delivery"` | `"shipping"` | `"dine_in"`)
    # - `"scheduled_for"` [String, nil] When the order would be for; null is as soon as possible.
    module OrderQuoteFulfillment; end

    # - `"product_id"` [String]
    # - `"name"` [String]
    # - `"quantity"` [Integer]
    # - `"list_unit_price"` [Hash] ({Money}) What a unit costs for the way the order is paid, before any discount.
    # - `"unit_price"` [Hash] ({Money})
    # - `"discount"` [Hash] ({Money}) What a promotion or the discount code takes off the line.
    # - `"total"` [Hash] ({Money})
    module OrderQuoteItemsItem; end

    # - `"id"` [String, nil]
    # - `"name"` [String]
    # - `"amount"` [Hash] ({Money})
    module OrderQuotePromotionsItem; end

    # - `"reason"` [String] (`"intake_paused"` | `"below_minimum"` | `"off_menu"`) `intake_paused`: the business is not taking orders now. `below_minimum`: what goes to an address adds up to less than the minimum. `off_menu`: something in it is only sold at other hours (`menu_hours` in the order settings).
    # - `"detail"` [String] The reason as `order.rejected` would say it, in the workspace's language.
    module OrderQuoteBlockedByItem; end

    # - `"free"` [Boolean] Whether the order reached free delivery.
    # - `"free_from"` [Hash, nil] ({Money}) From what amount of products it is free; null: never.
    # - `"missing_for_free"` [Hash] ({Money}) What is still missing to reach free delivery.
    # - `"minimum"` [Hash, nil] ({Money}) What the products must add up to; null: no minimum.
    # - `"short_of_minimum"` [Hash] ({Money}) What is missing to that minimum; 0 when reached. Above 0 the order is not taken, by the assistant or by `POST /orders`, unless it is sent with `override_rules`.
    module OrderQuoteDelivery; end

    # What an order would cost, without placing it.
    #
    # - `"object"` [String] (`"order_quote"`)
    # - `"location_id"` [String]
    # - `"fulfillment"` [Hash] ({OrderQuoteFulfillment})
    # - `"items"` [Array<Hash>] (each {OrderQuoteItemsItem}) The lines the order would have. A product an answer adds is a line of its own, and a line whose units answer differently is split.
    # - `"subtotal"` [Hash] ({Money})
    # - `"discount"` [Hash] ({Money})
    # - `"discount_code"` [String, nil] The discount code it is priced with, when it applies.
    # - `"discount_code_set_aside"` [String, nil] A valid code that was sent and not used, because the promotions save the customer more.
    # - `"promotions"` [Array<Hash>] (each {OrderQuotePromotionsItem})
    # - `"delivery_fee"` [Hash] ({Money})
    # - `"total"` [Hash] ({Money})
    # - `"payment_method"` [String, nil] (`"online"` | `"online_transfer"` | `"bank_transfer"` | `"cash"`) The way of paying it is priced for.
    # - `"payment_required"` [Boolean] Whether the order has to be paid before it is prepared: it would be created as `pending_payment`.
    # - `"blocked_by"` [Array<Hash>] (each {OrderQuoteBlockedByItem}) Why `POST /orders` would refuse this order as it was sent, though it has a price. Empty when it would be taken, and always empty when it was sent with `override_rules`.
    # - `"delivery"` [Hash, nil] ({OrderQuoteDelivery}) The delivery's terms, for an order that goes to an address. Null for a pickup.
    module OrderQuote; end

    # - `"scheduled_for"` [String] The new moment the customer gets it, in UTC, inside the location's opening hours.
    # - `"notify_customer"` [Boolean] (may be left out) Whether the customer is told on WhatsApp. Left out, they are.
    module OrderReschedule; end

    # - `"start_time"` [String]
    # - `"end_time"` [String]
    module OrderSettingsMenuHoursItemHours; end

    # - `"name"` [String]
    # - `"weekdays"` [Array<Integer>] The days it runs on in the location's week, 0 being Sunday.
    # - `"hours"` [Hash] ({OrderSettingsMenuHoursItemHours})
    # - `"product_ids"` [Array<String>]
    # - `"category_ids"` [Array<String>]
    module OrderSettingsMenuHoursItem; end

    # Whether orders are being taken right now.
    #
    # - `"paused"` [Boolean] Whether the business stopped taking orders for now. Meanwhile the assistant takes none and `POST /orders` answers `order.rejected`, unless the order is sent with `override_rules`.
    # - `"paused_until"` [String, nil] When the pause lifts by itself; null while not paused, or until someone resumes it.
    module OrderSettingsIntake; end

    # How a location takes orders.
    #
    # - `"object"` [String] (`"order_settings"`)
    # - `"location_id"` [String]
    # - `"fulfillment_modes"` [Array<String>] (each `"pickup"` | `"delivery"` | `"shipping"`) The ways an order reaches the customer here.
    # - `"default_fulfillment_mode"` [String] (`"pickup"` | `"delivery"` | `"shipping"`) The one an order takes when it names none.
    # - `"same_day_only"` [Boolean] Whether orders are only taken for today; otherwise they can be scheduled for a later day.
    # - `"delivery_fee"` [Hash] ({Money}) What a delivery costs where a zone or a slot does not say otherwise.
    # - `"minimum_order"` [Hash, nil] ({Money}) What a delivery's products must add up to; null is no minimum. A zone may set its own.
    # - `"free_delivery_from"` [Hash, nil] ({Money}) From what amount of products the delivery is free; null is never.
    # - `"payment_methods"` [Array<String>] (each `"online"` | `"online_transfer"` | `"bank_transfer"` | `"cash"`) The ways an order can be paid here. `cash` is paid when it is picked up or delivered, never for a shipment.
    # - `"menu_hours"` [Array<Hash>] (each {OrderSettingsMenuHoursItem}) Parts of the catalog only sold at some hours, on the location's clock. A product in several is sold during each; one in none, at any time.
    # - `"intake"` [Hash] ({OrderSettingsIntake}) Whether orders are being taken right now.
    module OrderSettings; end

    # - `"answer_id"` [String] The `id` of an answer of one of the product's `options`.
    # - `"quantity"` [Integer] (may be left out) How many units of the line take it. Left out, all of them.
    module OrderUpdateItemsItemAnswersItem; end

    # - `"product_id"` [String] The product's `id`, or `ext:` followed by your `external_id`.
    # - `"quantity"` [Integer]
    # - `"notes"` [String] (may be left out)
    # - `"answers"` [Array<Hash>] (each {OrderUpdateItemsItemAnswersItem}; may be left out) The answers to the product's `options`. An option left unanswered takes its default; a required one without a default must be answered.
    module OrderUpdateItemsItem; end

    # - `"address"` [String] (may be left out) Where it goes now, for a delivery or a shipment. On its own it changes no price.
    # - `"notes"` [String, nil] (may be left out) Floor, apartment and what the courier needs to know, for a delivery. `null` or an empty text clears them.
    # - `"delivery_zone_id"` [String] (may be left out) The delivery zone it goes to now, from `GET /delivery-options`: the delivery fee is ruled again for it, free delivery included. Left out, the order keeps the fee it was taken with. Only for a delivery that is not in a delivery slot.
    module OrderUpdateFulfillment; end

    # - `"items"` [Array<Hash>] (each {OrderUpdateItemsItem}; may be left out) The lines the order has from now on: every product it keeps, with its quantity and answers, and any it adds. A line left out is removed. Left out altogether, the order's lines stay as they are.
    # - `"fulfillment"` [Hash] ({OrderUpdateFulfillment}; may be left out)
    # - `"notify_customer"` [Boolean] (may be left out) Whether the customer is told on WhatsApp. Left out, they are. The message only goes out while they can be written to freely, within 24 hours of their last message to the business: `customer_notified` says whether it did.
    # - `"override_rules"` [Boolean] (may be left out) For a point of sale the team operates: `true` lets the change leave a delivery under its minimum, as the team may. Left out, `false`: that is refused with `order.rejected`.
    module OrderUpdate; end

    # - `"brand"` [String, nil]
    # - `"last_four"` [String, nil] The last four digits, never more of the card.
    module PaymentProviderDetailsCard; end

    # - `"method_type"` [String, nil] How the provider says it was paid, in its own words: a card, or the bank transfer of the country.
    # - `"card"` [Hash, nil] ({PaymentProviderDetailsCard}) The card it was paid with. Null otherwise.
    # - `"installments"` [Integer, nil] How many installments the payer chose.
    module PaymentProviderDetails; end

    # - `"currency"` [String] The currency the business is settled in. Every amount here is in it.
    # - `"gross"` [Hash] ({Money}) What the payment was worth before the provider's fees.
    # - `"fees"` [Hash] ({Money}) What the provider kept.
    # - `"net"` [Hash, nil] ({Money}) What reaches the business. Null while the provider is still working it out.
    # - `"net_after_refunds"` [Hash, nil] ({Money}) The net once refunds and chargebacks took theirs.
    # - `"available_on"` [String, nil] The day the provider estimates the money can be withdrawn, as `YYYY-MM-DD`.
    module PaymentSettlement; end

    # - `"type"` [String] (`"order"` | `"booking"` | `"enrollment"` | `"membership"` | `"work_order"` | `"table_reservation"`)
    # - `"id"` [String]
    module PaymentPays; end

    # - `"alias"` [String, nil]
    # - `"cvu"` [String]
    # - `"holder"` [String, nil] Who holds the CVU, as the customer's bank shows it before they send the money.
    module PaymentTransfer; end

    # Money asked of a customer, or collected from them.
    #
    # - `"id"` [String]
    # - `"object"` [String] (`"payment"`)
    # - `"location_id"` [String]
    # - `"status"` [String] (`"pending"` | `"pending_review"` | `"paid"` | `"refund_processing"` | `"refunded"` | `"disputed"` | `"failed"` | `"canceled"` | `"expired"`) `pending` waits for the customer to pay; `pending_review` waits for the team: a transfer the customer reported, or a charge to check with the provider (it came for another amount, or twice); `paid` was collected; `refund_processing` is being given back; `refunded` was given back in full; `disputed` is a charge the customer contested; `failed`, `canceled` and `expired` collected nothing.
    # - `"method"` [String, nil] (`"cash"` | `"bank_transfer"` | `"card"` | `"other"`) How it was paid: for a payment the team recorded, and for a live charge the team took at the counter or in the panel (`card`, or `bank_transfer` for a QR or CVU transfer). Null for one the customer paid online from a link.
    # - `"provider"` [String] (`"manual"` | `"cresium"` | `"mercado_pago"` | `"stripe"` | `"other"`) Who handled the money: `manual` was recorded by the team or by your system, `cresium`, `mercado_pago` and `stripe` collected it into the business's own account with them (a link the customer paid, or a live charge at the counter), and `other` is a provider the business used before.
    # - `"kind"` [String] (`"deposit"` | `"full"` | `"recurring"` | `"adjustment"`) What part it pays: a `deposit` to hold a booking, the `full` amount, a `recurring` fee of a membership, or an `adjustment` after a change.
    # - `"amount"` [Hash] ({Money})
    # - `"refunded"` [Hash] ({Money}) How much of it was given back to the customer.
    # - `"net"` [Hash, nil] ({Money}) What reached the business after the provider's fee. Null until the provider settles it, and for a manual payment.
    # - `"fee"` [Hash, nil] ({Money}) What the provider kept. Null while `net` is.
    # - `"settled_at"` [String, nil] When the provider said the money was settled.
    # - `"provider_details"` [Hash, nil] ({PaymentProviderDetails}) What the provider says of how the customer paid, once it has it. Null for a manual payment and while the provider has said nothing.
    # - `"settlement"` [Hash, nil] ({PaymentSettlement}) What the payment left the business, as its provider tells it. Null for a manual payment and until the provider does.
    # - `"reference"` [String] Wonkka's own reference for the payment, the one the provider's records carry.
    # - `"external_id"` [String, nil] Your id for the payment, when your system recorded it. Use it to address the payment as `ext:<external_id>`.
    # - `"pays"` [Hash, nil] ({PaymentPays}) What it pays for: an order, a booking, an enrollment, a membership, a work order or the deposit of a table reservation, by its `id`. Null for a payment asked for on its own.
    # - `"customer_id"` [String, nil]
    # - `"invoice_id"` [String, nil] The invoice issued for it, when there is one.
    # - `"checkout_url"` [String, nil] Where the customer pays, while the payment is `pending` and was asked for online. Null otherwise, and for a transfer: see `transfer`.
    # - `"transfer"` [Hash, nil] ({PaymentTransfer}) How the customer pays a transfer to the business's CVU at Cresium, while the payment is `pending`: the alias and CVU to give them as they are. Null otherwise.
    # - `"expires_at"` [String, nil] Until when it can be paid.
    # - `"paid_at"` [String, nil]
    # - `"created_at"` [String] A moment in UTC, in ISO 8601.
    # - `"updated_at"` [String] A moment in UTC, in ISO 8601.
    module Payment; end

    # - `"method"` [String] (`"cash"` | `"bank_transfer"` | `"card"` | `"other"`; may be left out) How the money arrived. Left out, `bank_transfer`.
    # - `"external_id"` [String] (may be left out) Your id for the payment, such as the bank's own.
    # - `"note"` [String] (may be left out)
    # - `"notify_customer"` [Boolean] (may be left out) Whether the customer gets the receipt on WhatsApp. Left out, the business's own rule decides.
    module PaymentConfirm; end

    # - `"object"` [String] (`"list"`)
    # - `"data"` [Array<Hash>] (each {Payment})
    # - `"next_cursor"` [String, nil] Send it as `cursor` to read the next page. Null on the last page.
    module PaymentList; end

    # - `"reason"` [String] Why the transfer is not taken. The customer reads it.
    module PaymentReject; end

    # - `"order_id"` [String] (may be left out) The order: its `id`, or `ext:` followed by your `external_id` to ask payment for.
    # - `"booking_id"` [String] (may be left out) The booking: its `id`, or `ext:` followed by your `external_id` to ask payment for.
    # - `"enrollment_id"` [String] (may be left out) The enrollment, by its `id` to ask payment for.
    # - `"work_order_id"` [String] (may be left out) The work order, by its `id` to ask payment for.
    module PaymentRequest; end

    # - `"reason"` [String] Why it is annulled. The team reads it in the payment.
    # - `"reopen"` [Boolean] (may be left out) Whether what it paid for goes back to waiting for payment (`true`) or stays confirmed (`false`). Left out, it stays confirmed.
    module PaymentVoid; end

    # - `"payment_method"` [String] (`"online"` | `"online_transfer"` | `"bank_transfer"` | `"cash"`)
    # - `"price"` [Hash] ({Money})
    module ProductPaymentPricesItem; end

    # - `"price"` [Hash] ({Money})
    # - `"effective_on"` [String] The day it holds from, as `YYYY-MM-DD` in the location's time zone.
    module ProductScheduledPrice; end

    # - `"product_id"` [String]
    # - `"external_id"` [String, nil]
    # - `"name"` [String]
    # - `"quantity"` [Integer] Units of it in one bundle.
    module ProductComponentsItem; end

    # - `"id"` [String]
    # - `"name"` [String]
    module ProductCategory; end

    # - `"until"` [String, nil] When it comes back by itself. Null: once someone says it is back.
    module ProductSoldOut; end

    # Something the business sells.
    #
    # - `"id"` [String]
    # - `"object"` [String] (`"product"`)
    # - `"location_id"` [String]
    # - `"external_id"` [String, nil] Your own code for the product (its SKU). Unique in the location. Use it to address the product as `ext:<external_id>`.
    # - `"name"` [String]
    # - `"alternate_names"` [Array<String>] Other names customers use for it; the WhatsApp assistant understands them and its search finds it by them. Up to 8, 40 characters each.
    # - `"description"` [String, nil]
    # - `"image_url"` [String, nil] A public link to the product's photo, as customers get it on WhatsApp. It changes when the photo does. Null when it has none.
    # - `"kind"` [String] (`"item"` | `"family"` | `"bundle"`) `item` is sold as is. `family` groups variants and is never sold itself. `bundle` is sold at its own price and delivers other products.
    # - `"parent_id"` [String, nil] The family this product is a variant of, if any.
    # - `"variant_label"` [String, nil] What tells this variant apart inside its family.
    # - `"price"` [Hash, nil] ({Money}) The list price. Null when the product has no price yet.
    # - `"stock"` [Integer, nil] Units on hand. Null when the product is not counted, or is sold by date.
    # - `"available"` [Integer, nil] Units an order can still take: `stock` less what the orders being paid, prepared or already delivered hold. For a bundle, what its own count and its components' leave. Null when nothing limits it.
    # - `"payment_prices"` [Array<Hash>] (each {ProductPaymentPricesItem}) What the product costs paid a certain way, where that differs from `price`. Empty when it costs the same however it is paid.
    # - `"scheduled_price"` [Hash, nil] ({ProductScheduledPrice}) The next list price the business scheduled, which an order for that day or later already pays. Null when none is scheduled.
    # - `"components"` [Array<Hash>] (each {ProductComponentsItem}) What one unit of a bundle delivers. Empty for any other product.
    # - `"category"` [Hash, nil] ({ProductCategory}) The catalog category it is listed under.
    # - `"sold_out"` [Hash, nil] ({ProductSoldOut}) Set while the business marked it as run out, whatever its `stock` says: `available` is 0 meanwhile. Null when it is not. One that comes back by itself sends no event.
    # - `"active"` [Boolean] Whether customers can be offered the product.
    # - `"featured"` [Boolean] Whether the business recommends it first.
    # - `"food_labels"` [Array<String>] (each `"gluten_free"` | `"vegan"` | `"vegetarian"` | `"lactose_free"` | `"contains_gluten"` | `"contains_milk"` | `"contains_egg"` | `"contains_fish"` | `"contains_shellfish"` | `"contains_peanuts"` | `"contains_nuts"` | `"contains_soy"` | `"contains_sesame"` | `"contains_sulphites"`) For food: who it suits, such as `gluten_free`, and the allergens it contains, such as `contains_milk`. Empty means the business has not said, never that it contains none.
    # - `"options"` [Array<Hash>] (each {ProductOption}) What the business asks about each unit ordered, such as its scent or whether the customer brings a container. Send the answers picked in the order's `items[].answers`. Empty when it asks nothing.
    # - `"created_at"` [String] A moment in UTC, in ISO 8601.
    # - `"updated_at"` [String] A moment in UTC, in ISO 8601.
    module Product; end

    # - `"object"` [String] (`"list"`)
    # - `"data"` [Array<Hash>] (each {Product})
    # - `"next_cursor"` [String, nil] Send it as `cursor` to read the next page. Null on the last page.
    module ProductAvailabilityList; end

    # - `"product_id"` [String] The product's `id`, or `ext:` followed by your `external_id`.
    # - `"available"` [Boolean] `false` marks it sold out: nobody can order it, on WhatsApp, the digital menu, the counter or here. `true` puts it back.
    # - `"until"` [String] (`"today"` | `"back"`; may be left out) For one sold out: `today` puts it back by itself the next morning, at 6 on the location's clock; `back` waits until it is made available again. Left out, `today`.
    module ProductAvailabilityRequestProductsItem; end

    # - `"products"` [Array<Hash>] (each {ProductAvailabilityRequestProductsItem})
    module ProductAvailabilityRequest; end

    # - `"id"` [String]
    # - `"object"` [String] (`"product"`)
    # - `"deleted"` [Boolean]
    module ProductDeleted; end

    # - `"object"` [String] (`"list"`)
    # - `"data"` [Array<Hash>] (each {Product})
    # - `"next_cursor"` [String, nil] Send it as `cursor` to read the next page. Null on the last page.
    module ProductList; end

    # - `"id"` [String] Send it as `answer_id` when creating an order.
    # - `"external_id"` [String, nil] Your own id for the answer, unique in its option.
    # - `"label"` [String]
    # - `"surcharge"` [Hash] ({Money}) What it adds to the price of each unit that takes it.
    # - `"adds_product_id"` [String, nil] A product of the catalog the answer adds to the order, one per unit that takes it, at that product's price.
    # - `"default"` [Boolean] Taken when the order does not answer the option.
    # - `"available"` [Boolean] False while it ran out: an order cannot take it until the business turns it back on.
    # - `"group"` [String, nil] The section the answer is listed under, such as a family of flavors.
    module ProductOptionAnswersItem; end

    # Something the business asks about a product when it is ordered.
    #
    # - `"id"` [String]
    # - `"external_id"` [String, nil] Your own id for the option, when you gave it one with `PUT /products/{id}/options`.
    # - `"name"` [String] The option's short name, as the business calls it.
    # - `"question"` [String] What the customer is asked.
    # - `"required"` [Boolean] Whether an order must answer it. One with a default answer takes it when the order sends none.
    # - `"max_choices"` [Integer] How many answers a line may take. With 1, each unit takes one answer and the units of a line may answer differently.
    # - `"answers"` [Array<Hash>] (each {ProductOptionAnswersItem})
    module ProductOption; end

    # - `"options"` [Array<Hash>] (each {ProductOptionWrite}) Up to 20 options, by your ids.
    # - `"replace"` [Boolean] (may be left out) Left out, nothing you did not name is touched. `true` makes the request the whole truth for what your system made: an option of the product you did not name stops being asked for it, and is deleted when it has an `external_id` and no other product or category uses it; an answer with an `external_id` that you did not name is deleted from the options you sent. Options and answers made in the panel, which have no `external_id`, are never deleted.
    module ProductOptionsSyncRequest; end

    # What it adds to the price of each unit that takes it. Not together with `adds_product_id`.
    #
    # - `"amount"` [Integer]
    # - `"currency"` [String] Must be the workspace's currency.
    module ProductOptionWriteAnswersItemSurcharge; end

    # - `"external_id"` [String] Your own id for the answer, unique in its option. It decides which answer is updated; a new one adds an answer.
    # - `"label"` [String] (may be left out) Required for a new answer.
    # - `"surcharge"` [Hash] ({ProductOptionWriteAnswersItemSurcharge}; may be left out) What it adds to the price of each unit that takes it. Not together with `adds_product_id`.
    # - `"adds_product_id"` [String, nil] (may be left out) A product sold as is that the answer adds to the order, one per unit that takes it: its `id`, or `ext:` followed by your `external_id`. `null` stops adding it.
    # - `"default"` [Boolean] (may be left out) Taken when the order does not answer the option.
    # - `"available"` [Boolean] (may be left out) False while it ran out: kept, but no order can take it. Left out, a new answer is available and an existing one keeps what it had.
    # - `"group"` [String, nil] (may be left out) The section the answer is listed under, such as a family of flavors. `null` takes it out of its section.
    module ProductOptionWriteAnswersItem; end

    # - `"external_id"` [String] Your own id for the option, unique in the location. It decides which option is updated; a new one creates an option.
    # - `"name"` [String] (may be left out) The option's short name, as the business calls it. Required for a new option.
    # - `"question"` [String] (may be left out) What the customer is asked. Required for a new option.
    # - `"required"` [Boolean] (may be left out) Whether an order must answer it. True for a new option when left out.
    # - `"max_choices"` [Integer] (may be left out) How many answers a line may take; 1 for a new option when left out.
    # - `"product_max_choices"` [Integer, nil] (may be left out) How many answers this product takes, when it is not the option's `max_choices`: a 1/4 kg takes 3 flavors where the kilo takes 4. Only with several answers allowed. `null` goes back to the option's own; left out, it stays as it is.
    # - `"answers"` [Array<Hash>] (each {ProductOptionWriteAnswersItem}; may be left out) The answers to add or update, by your ids. A new option needs at least one.
    module ProductOptionWrite; end

    # - `"delta"` [Integer] Units that came in (positive) or went out (negative). The product's count moves by this much, whatever it is now.
    # - `"reason"` [String] (`"received"` | `"sold_elsewhere"` | `"damaged"` | `"correction"` | `"count"`) Why. `received`: stock came in. `sold_elsewhere`: units sold outside Wonkka, at a counter or another channel. `damaged`: broken, expired or lost. `count`: a recount found a difference. `correction`: anything else.
    # - `"note"` [String] (may be left out) A line the team reads in the product's stock history.
    # - `"external_id"` [String] (may be left out) Your own id for the adjustment. Sending the same one again for the product moves nothing and answers with the product as it is, so a retry is safe.
    module ProductStockAdjustRequest; end

    # What a sync changed.
    #
    # - `"object"` [String] (`"product_sync"`)
    # - `"created"` [Integer] Products that did not exist.
    # - `"updated"` [Integer] Products that were changed.
    # - `"skipped"` [Integer] Products left as they were; each result says why.
    # - `"images_queued"` [Integer] Images Wonkka is copying in the background.
    # - `"results"` [Array<Hash>] (each {ProductSyncResult}) One per product sent, in the order they were sent.
    module ProductSync; end

    # - `"products"` [Array<Hash>] (each {ProductWrite}) From 1 to 100 products.
    module ProductSyncRequest; end

    # - `"external_id"` [String]
    # - `"id"` [String, nil] The product's id in Wonkka; null when it was skipped.
    # - `"status"` [String] (`"created"` | `"updated"` | `"skipped"`)
    # - `"reason"` [String, nil] (`"name_and_price_required"` | `"is_a_family"` | `"not_a_family"` | `"advanced_catalog_required"` | `"parent_rejected"` | `"in_use"` | `"components_rejected"` | `"cannot_be_bundle"` | `"external_id_taken"`) Why it was skipped. `name_and_price_required`: the code is new and a product cannot be created without both (a family needs its name). `is_a_family`: the code belongs to a family, which groups variants and is not sold itself. `not_a_family`: it was sent as a family and the code belongs to a product. `advanced_catalog_required`: families, variants and bundles need the advanced catalog, which the workspace does not have. `parent_rejected`: no family has that `parent_external_id`, or another of its variants already has the label. `in_use`: it cannot be withdrawn while an answer of a product option adds it to orders. `components_rejected`: a bundle's `components` name a product that does not exist, a family, another bundle, a product sold by date or the bundle itself, or a product that is not a bundle yet was sent as one without them. `cannot_be_bundle`: the product is sold by date, or another bundle delivers it. `external_id_taken`: the code belongs to a service or a class of the location.
    # - `"stock_ignored"` [Boolean] True when a `stock` was sent for a product sold by date, whose stock lives in each date.
    module ProductSyncResult; end

    # The list price, in the minor unit. Required to create a product.
    #
    # - `"amount"` [Integer]
    # - `"currency"` [String] Must be the workspace's currency.
    module ProductWritePrice; end

    # - `"product_id"` [String] The product one bundle delivers: its `id`, or `ext:` followed by your `external_id`. It may come earlier in the same request.
    # - `"quantity"` [Integer] Units of it in one bundle.
    module ProductWriteComponentsItem; end

    # - `"amount"` [Integer]
    # - `"currency"` [String] Must be the workspace's currency.
    module ProductWritePaymentPricesItemPrice; end

    # - `"payment_method"` [String] (`"online"` | `"online_transfer"` | `"bank_transfer"` | `"cash"`)
    # - `"price"` [Hash] ({ProductWritePaymentPricesItemPrice})
    module ProductWritePaymentPricesItem; end

    # - `"external_id"` [String] Your own code for the product. It decides which product is updated; a new code creates one.
    # - `"name"` [String] (may be left out) Required to create a product.
    # - `"alternate_names"` [Array<String>] (may be left out) Other names customers use for it; the WhatsApp assistant understands them and its search finds it by them. Up to 8, 40 characters each. The list replaces the one stored, without repeats or the name itself; send it empty to clear them. Left out, they stay as they are.
    # - `"price"` [Hash] ({ProductWritePrice}; may be left out) The list price, in the minor unit. Required to create a product.
    # - `"category"` [String] (may be left out) Created when the location has no category by that name.
    # - `"stock"` [Integer, nil] (may be left out) Units on hand; `null` stops counting. Left as it is when omitted, and for products sold by date.
    # - `"description"` [String] (may be left out)
    # - `"featured"` [Boolean] (may be left out) Whether the business recommends it first.
    # - `"food_labels"` [Array<String>] (each `"gluten_free"` | `"vegan"` | `"vegetarian"` | `"lactose_free"` | `"contains_gluten"` | `"contains_milk"` | `"contains_egg"` | `"contains_fish"` | `"contains_shellfish"` | `"contains_peanuts"` | `"contains_nuts"` | `"contains_soy"` | `"contains_sesame"` | `"contains_sulphites"`; may be left out) For food: who it suits and the allergens it contains. The list replaces the one it had; left out, it stays. A dish that is `gluten_free` cannot also be `contains_gluten`. Families take none: each variant has its own.
    # - `"active"` [Boolean] (may be left out) `false` withdraws the product: customers are no longer offered it, and its history stays. `true` brings it back. Withdrawing a family withdraws its variants.
    # - `"kind"` [String] (`"item"` | `"family"` | `"bundle"`; may be left out) `family` creates or updates a family: a name that groups variants, with no price or stock of its own. `bundle` creates a bundle or turns a product into one: it is sold at its own price and delivers its `components`. Left out, a product sold as is, and a bundle stays a bundle. A product never becomes a family, nor a family a product.
    # - `"components"` [Array<Hash>] (each {ProductWriteComponentsItem}; may be left out) What one unit of a bundle delivers, only with `kind` set to `bundle`. The list replaces the one the bundle had; left out, a bundle keeps its components. Each one is a product sold as is, counted from its own stock: not a family, another bundle or a product sold by date.
    # - `"parent_external_id"` [String, nil] (may be left out) The `external_id` of the family this product is a variant of; the family may come earlier in the same request. `null` takes it out of its family. Left as it is when omitted.
    # - `"variant_label"` [String, nil] (may be left out) What tells this variant apart inside its family, unique in it. Only for a product with a family.
    # - `"payment_prices"` [Array<Hash>] (each {ProductWritePaymentPricesItem}; may be left out) What the product costs paid a certain way. The list replaces the one the product had: send it empty to charge `price` however it is paid.
    # - `"image_url"` [String] (may be left out) A public `http(s)` address of a JPEG or PNG. Wonkka copies it in the background.
    module ProductWrite; end

    # - `"day_of_week"` [Integer] The day of the week, from 0 (Sunday) to 6 (Saturday).
    # - `"start_time"` [String] When it opens, as `HH:MM` in the location's time zone.
    # - `"end_time"` [String] When it closes, as `HH:MM` in the location's time zone.
    module ProfessionalWorkingHoursItem; end

    # Someone of the team who attends bookings.
    #
    # - `"id"` [String]
    # - `"object"` [String] (`"professional"`)
    # - `"location_id"` [String]
    # - `"name"` [String]
    # - `"alternate_names"` [Array<String>] Other names customers call this person by; the WhatsApp assistant understands them and its search finds the person by any of them. Up to 8, 40 characters each.
    # - `"avatar_url"` [String, nil] Their photo, when they have one.
    # - `"status"` [String] (`"active"` | `"inactive"` | `"archived"`) `active` takes bookings; `inactive` is on leave and takes none for now; `archived` no longer works there.
    # - `"service_ids"` [Array<String>] The services this person attends.
    # - `"working_hours"` [Array<Hash>] (each {ProfessionalWorkingHoursItem}) The hours they usually work each week, in the location's time zone: their own when they have any, else the location's. Their hours changes (`GET /hours-changes`) replace them on their dates, and on the dates of one of the location's they work only what it leaves open. `GET /services/{id}/availability` reads all of it.
    module Professional; end

    # - `"object"` [String] (`"list"`)
    # - `"data"` [Array<Hash>] (each {Professional})
    # - `"next_cursor"` [String, nil] Send it as `cursor` to read the next page. Null on the last page.
    module ProfessionalList; end

    # What it does to each unit it applies to.
    #
    # - `"type"` [String] (`"percentage"` | `"fixed"` | `"price"`) `percentage` takes a share off each unit, `fixed` an amount off each unit, and `price` sets what each unit costs.
    # - `"percent"` [Float, nil] The share taken off, for `percentage`: 10 is 10%.
    # - `"amount"` [Hash, nil] ({Money}) The amount off each unit for `fixed`, or the unit's price for `price`.
    module PromotionDiscount; end

    # - `"start_time"` [String]
    # - `"end_time"` [String]
    module PromotionHours; end

    # A discount the business gives without a code. Each line takes the one promotion that saves the most; promotions never add up with each other or with a discount code.
    #
    # - `"id"` [String]
    # - `"object"` [String] (`"promotion"`)
    # - `"location_id"` [String]
    # - `"name"` [String]
    # - `"status"` [String] (`"active"` | `"inactive"`) `active` applies to orders; `inactive` is switched off.
    # - `"discount"` [Hash] ({PromotionDiscount}) What it does to each unit it applies to.
    # - `"applies_to_all"` [Boolean] Whether it applies to every product; otherwise only to `product_ids` and `category_ids`.
    # - `"product_ids"` [Array<String>]
    # - `"category_ids"` [Array<String>]
    # - `"excluded_product_ids"` [Array<String>] Products inside what it targets that never take it; they still count toward its minimums.
    # - `"excluded_category_ids"` [Array<String>]
    # - `"min_quantity"` [Integer] Units of what it targets the order needs; 1 is any amount.
    # - `"max_quantity"` [Integer, nil] Units past which it stops; null is no limit.
    # - `"min_subtotal"` [Hash] ({Money}) What the products it targets must add up to; 0 is any amount.
    # - `"payment_methods"` [Array<String>] (each `"online"` | `"online_transfer"` | `"bank_transfer"` | `"cash"`) The ways of paying it runs for. Empty is any.
    # - `"weekdays"` [Array<Integer>] The days it runs on in the location's week, 0 being Sunday.
    # - `"hours"` [Hash, nil] ({PromotionHours}) The hours it runs at on those days, on the location's clock; null is all day. Hours that end at or before they start go on past midnight.
    # - `"exclusive"` [Boolean] When it applies, no other promotion runs on the same order.
    module Promotion; end

    # - `"object"` [String] (`"list"`)
    # - `"data"` [Array<Hash>] (each {Promotion})
    # - `"next_cursor"` [String, nil] Send it as `cursor` to read the next page. Null on the last page.
    module PromotionList; end

    # - `"id"` [String]
    # - `"external_id"` [String, nil]
    # - `"name"` [String, nil]
    # - `"phone"` [String, nil]
    module QuoteCustomer; end

    # What the assistant quoted a customer before their order, kept as the PDF it sent.
    #
    # - `"id"` [String]
    # - `"object"` [String] (`"quote"`)
    # - `"reference"` [String] What the quote is called, as its PDF prints it.
    # - `"location_id"` [String]
    # - `"customer"` [Hash, nil] ({QuoteCustomer}) Who it was quoted for. Null for someone who was not a customer of the business yet and never confirmed it.
    # - `"total"` [Hash] ({Money}) What the quote adds up to. Before delivery when it was sent ahead of the customer saying how they get their order.
    # - `"order_id"` [String, nil] The order it became, once the customer confirmed it. Null until then.
    # - `"pdf_url"` [String] The quote as a PDF, as the customer received it. A public link: anyone who has it opens it, without the API key.
    # - `"created_at"` [String] A moment in UTC, in ISO 8601.
    module Quote; end

    # - `"object"` [String] (`"list"`)
    # - `"data"` [Array<Hash>] (each {Quote})
    # - `"next_cursor"` [String, nil] Send it as `cursor` to read the next page. Null on the last page.
    module QuoteList; end

    # Whose it is. Their name and phone are read from `GET /customers/{id}`, with its own scope.
    #
    # - `"id"` [String]
    # - `"external_id"` [String, nil]
    module RecordRequestCustomer; end

    # The record type.
    #
    # - `"id"` [String]
    # - `"name"` [String, nil] What the business calls it. Null when the type is `restricted`.
    # - `"restricted"` [Boolean] Whether only some of the team may read its records. Its name then stays out of the API.
    module RecordRequestType; end

    # A link a customer fills in a record from.
    #
    # - `"id"` [String]
    # - `"object"` [String] (`"record_request"`)
    # - `"location_id"` [String]
    # - `"customer"` [Hash] ({RecordRequestCustomer}) Whose it is. Their name and phone are read from `GET /customers/{id}`, with its own scope.
    # - `"attendee_name"` [String, nil] Who it is about, when it is someone the customer books for, such as their son. Null: the customer themselves.
    # - `"type"` [Hash] ({RecordRequestType}) The record type.
    # - `"booking_id"` [String, nil]
    # - `"status"` [String] (`"open"` | `"completed"` | `"expired"` | `"canceled"`) `open` waits for the customer; `completed` was answered; `expired` ran past `expires_at`; `canceled` was called off.
    # - `"url"` [String, nil] The page where the customer fills in and signs the record. Whoever has it can answer for them: give it to the customer alone. Null once it is not `open`.
    # - `"delivery"` [String, nil] (`"queued"` | `"not_sent"`) With `send`: `queued` is on its way on WhatsApp; `not_sent` could not go (the customer has no WhatsApp here or opted out, or the business turned that message off), so give them the `url` yourself. Null when it was not asked to be sent.
    # - `"expires_at"` [String] A moment in UTC, in ISO 8601.
    # - `"created_at"` [String] A moment in UTC, in ISO 8601.
    module RecordRequest; end

    # - `"customer_id"` [String] Who is asked: the customer's `id`, or `ext:` followed by your `external_id`.
    # - `"record_type_id"` [String] Which record, from `GET /record-types`: one whose `customer_fills` is true.
    # - `"booking_id"` [String] (may be left out) The customer's booking it is for, by its `id` or `ext:` and your `external_id`. The record then shows with that visit. When the booking is for someone else (`attendee_name`), the record asked for is theirs.
    # - `"attendee_name"` [String] (may be left out) Whose record it is, when it is someone the customer books for and there is no booking to say so. Leave it out with `booking_id`.
    # - `"send"` [Boolean] (may be left out) Whether Wonkka sends the link to the customer on WhatsApp. Left out or `false`, nothing is sent and `url` is yours to give them.
    module RecordRequestCreate; end

    # A kind of record the business keeps about its customers, with its rules. Its document and fields are not part of the API.
    #
    # - `"id"` [String]
    # - `"object"` [String] (`"record_type"`)
    # - `"location_id"` [String]
    # - `"name"` [String, nil] What the business calls it. Null when the type is `restricted`: the panel shows which one has this `id`.
    # - `"restricted"` [Boolean] Whether only some of the team may read its records (managers, or who wrote each one). Its name and its records stay out of the API; whether a customer has it does not.
    # - `"frequency"` [String] (`"once"` | `"visit"`) `once`: one in force per customer, such as a medical clearance. `visit`: an entry per visit, which is never asked for and never expires.
    # - `"customer_fills"` [Boolean] Whether the customer fills it in from a link, which is what `POST /record-requests` gives. Otherwise only the team does, in the panel.
    # - `"expiry"` [String] (`"never"` | `"months"` | `"date"`) `never` expires; `months` after its date (`validity_months`); or on the `date` written on each record.
    # - `"validity_months"` [Integer, nil] How long it is valid, when `expiry` is `months`.
    # - `"reminds_expiry"` [Boolean] Whether the customer is asked for a new one on WhatsApp before it expires.
    # - `"booking_rule"` [String] (`"none"` | `"ask"` | `"require"`) What a booking does when the customer has none in force. `ask` sends them the link after booking. `require` refuses what the customer books on their own until it is complete, with the assistant or with `POST /bookings` (`booking.rejected`); the team still can, and so does `override_rules`. An enrollment made with `POST /enrollments` is the team's, and is not stopped.
    # - `"booking_service_ids"` [Array<String>, nil] The services `booking_rule` is about. Null: every service, or no rule.
    # - `"access_rule"` [String] (`"none"` | `"block"`) `block`: the door does not let in who has none in force (`record_required` in an access check).
    # - `"created_at"` [String] A moment in UTC, in ISO 8601.
    # - `"updated_at"` [String] A moment in UTC, in ISO 8601.
    module RecordType; end

    # - `"object"` [String] (`"list"`)
    # - `"data"` [Array<Hash>] (each {RecordType})
    # - `"next_cursor"` [String, nil] Send it as `cursor` to read the next page. Null on the last page.
    module RecordTypeList; end

    # Money of a payment that goes back to the customer.
    #
    # - `"id"` [String]
    # - `"object"` [String] (`"refund"`)
    # - `"payment_id"` [String]
    # - `"location_id"` [String]
    # - `"status"` [String] (`"pending"` | `"completed"` | `"failed"` | `"in_review"`) `pending` is on its way back to the customer; `completed` reached them; `failed` did not go through; `in_review` waits for the team: to check it with the provider.
    # - `"amount"` [Hash] ({Money})
    # - `"reason"` [String] Why the money goes back, as the team wrote it.
    # - `"requested_at"` [String, nil]
    # - `"completed_at"` [String, nil]
    # - `"created_at"` [String] A moment in UTC, in ISO 8601.
    # - `"updated_at"` [String] A moment in UTC, in ISO 8601.
    module Refund; end

    # How much goes back, in the payment's currency: a part of it. Left out, everything of the payment not given back yet.
    #
    # - `"amount"` [Integer]
    # - `"currency"` [String]
    module RefundCreateAmount; end

    # - `"amount"` [Hash] ({RefundCreateAmount}; may be left out) How much goes back, in the payment's currency: a part of it. Left out, everything of the payment not given back yet.
    # - `"reason"` [String] Why the money goes back. The team reads it in the payment.
    module RefundCreate; end

    # - `"object"` [String] (`"list"`)
    # - `"data"` [Array<Hash>] (each {Refund})
    # - `"next_cursor"` [String, nil] Send it as `cursor` to read the next page. Null on the last page.
    module RefundList; end

    # - `"added_units"` [Integer] (may be left out) How many periods to add, of the kind it was booked by (its `stay_unit`), for a rental sold that way. Send this or `ends_at`.
    # - `"ends_at"` [String] (may be left out) When it ends now, in ISO 8601: one of the ends `GET /bookings/{id}/extension` lists. The end the booking already has changes nothing, so sending this again is safe.
    # - `"notify_customer"` [Boolean] (may be left out) Whether the customer is told on WhatsApp. Left out, they are.
    module RentalExtend; end

    # - `"ends_at"` [String] When it would end: what `POST /bookings/{id}/extend` takes as `ends_at`.
    # - `"added_units"` [Integer, nil] How many periods that adds; null for a rental by the hour.
    # - `"price"` [Hash] ({Money}) What that adds to the booking's total.
    module RentalExtensionOptionsItem; end

    # Until when a rental can be kept, and what that costs.
    #
    # - `"object"` [String] (`"rental_extension"`)
    # - `"booking_id"` [String]
    # - `"ends_at"` [String] When the rental ends now.
    # - `"options"` [Array<Hash>] (each {RentalExtensionOptionsItem}) Every end it can be kept until, soonest first; empty when its unit is taken right after.
    module RentalExtension; end

    # Another period a rental is sold by, at its own price.
    #
    # - `"unit"` [String] (`"day"` | `"night"` | `"week"` | `"half_month"` | `"month"`) What one period of this rate is. Neither the rental's own `unit` nor another rate's.
    # - `"price"` [Hash] ({Money})
    # - `"min_units"` [Integer] The fewest periods it is rented for.
    # - `"max_units"` [Integer, nil] The most periods it is rented for; null: no limit of its own, up to 90 days or nights, 52 weeks, 24 half months or 12 months.
    module RentalRate; end

    # What one period of this rate costs, in the minor unit.
    #
    # - `"amount"` [Integer]
    # - `"currency"` [String] Must be the workspace's currency.
    module RentalRateWritePrice; end

    # - `"unit"` [String] (`"day"` | `"night"` | `"week"` | `"half_month"` | `"month"`) What one period of this rate is. Neither the rental's own `unit` nor another rate's.
    # - `"price"` [Hash] ({RentalRateWritePrice}) What one period of this rate costs, in the minor unit.
    # - `"min_units"` [Integer] (may be left out) The fewest periods it is rented for. Left out, 1.
    # - `"max_units"` [Integer, nil] (may be left out) The most periods it is rented for. Left out or null, no limit of its own: up to 90 days or nights, 52 weeks, 24 half months or 12 months.
    module RentalRateWrite; end

    # How a rental sold by dates works.
    #
    # - `"unit"` [String] (`"day"` | `"night"` | `"week"` | `"half_month"` | `"month"`) What one period is, and what the price is for: a `day` (a bike, a car), a `night` (a cabin), a `week`, a `half_month` of 15 days or a `month`, from a date to the same one of the next month (a parking space).
    # - `"start_time"` [String] When it is handed over on its first day, as `HH:MM` in the location's time zone.
    # - `"end_time"` [String] When it comes back, as `HH:MM`. No later than `start_time`, it ends on the date its last period is complete: one night, the next day; one month from the 5th, the 5th. Later than `start_time`, on the date before: one day comes back the same day. By the night it is never later.
    # - `"min_units"` [Integer] The fewest periods it is rented for.
    # - `"max_units"` [Integer, nil] The most periods it is rented for; null: no limit of its own, up to 90 days or nights, 52 weeks, 24 half months or 12 months.
    # - `"within_hours"` [Boolean] Whether it only starts and ends while the location is open.
    # - `"other_rates"` [Array<Hash>] (each {RentalRate}) The other periods it is sold by, each at its own price; empty when it is sold only by its `unit`.
    module RentalTerms; end

    # - `"unit"` [String] (`"day"` | `"night"` | `"week"` | `"half_month"` | `"month"`) What one period is, and what the price is for: a `day` (a bike, a car), a `night` (a cabin), a `week`, a `half_month` of 15 days or a `month`, from a date to the same one of the next month (a parking space).
    # - `"start_time"` [String] When it is handed over on its first day, as `HH:MM` in the location's time zone.
    # - `"end_time"` [String] When it comes back, as `HH:MM`. No later than `start_time`, it ends on the date its last period is complete: one night, the next day; one month from the 5th, the 5th. Later than `start_time`, on the date before: one day comes back the same day. By the night it is never later.
    # - `"min_units"` [Integer] (may be left out) The fewest periods it is rented for. Left out, 1.
    # - `"max_units"` [Integer, nil] (may be left out) The most periods it is rented for. Left out or null, no limit of its own: up to 90 days or nights, 52 weeks, 24 half months or 12 months.
    # - `"within_hours"` [Boolean] (may be left out) Whether it only starts and ends while the location is open. `false` for a place that takes guests on a day its desk is closed. Left out, `true`.
    # - `"other_rates"` [Array<Hash>] (each {RentalRateWrite}; may be left out) The other periods it is sold by, each at its own price: a bed by the night that is also rented by the week and by the month. They share its hours and its units. The list replaces the saved one, and an empty one removes them. Left out, the saved ones stay, except one with the `unit` you send as the rental's own.
    module RentalTermsWrite; end

    # - `"id"` [String]
    # - `"name"` [String]
    module ServiceCategory; end

    # - `"price"` [Hash] ({Money})
    # - `"effective_on"` [String] The day it holds from, as `YYYY-MM-DD` in the location's time zone.
    module ServiceScheduledPrice; end

    # What the business asks ahead to hold a time of this service.
    #
    # - `"requirement"` [String] (`"none"` | `"deposit"` | `"full"`) What a booking must pay ahead: nothing, a deposit, or the full price.
    # - `"deposit"` [Hash, nil] ({Money}) The deposit at the service's price, when `requirement` is `deposit`.
    module ServicePrepayment; end

    # The service's cancellation policy.
    #
    # - `"deadline_minutes"` [Integer] How long before the start a customer may still cancel and get money back. 0: no deadline.
    # - `"refund_percent"` [Integer] How much of what was paid goes back when they cancel in time, from 0 to 100.
    module ServiceCancellation; end

    # - `"id"` [String]
    # - `"name"` [String]
    module ServiceResourcesItem; end

    # Something customers book a time for.
    #
    # - `"id"` [String]
    # - `"object"` [String] (`"service"`)
    # - `"location_id"` [String]
    # - `"external_id"` [String, nil] Your own code for the service, when it has one. Unique in the location. Use it to address the service as `ext:<external_id>`.
    # - `"kind"` [String] (`"appointment"` | `"rental"`) An appointment with the business, or something it rents out.
    # - `"name"` [String]
    # - `"alternate_names"` [Array<String>] Other names customers use for it; the WhatsApp assistant understands them and its search finds it by them. Up to 8, 40 characters each.
    # - `"place"` [String] (`"business"` | `"customer"`) Where it is given: `business`, the customer comes; `customer`, the business goes to the customer's address, which `createBooking` then asks for in `visit`.
    # - `"bookable"` [Boolean] Whether customers can book it now: false once it is switched off or left without a price. Lists return only bookable services; an event's data may carry one that is not.
    # - `"description"` [String, nil]
    # - `"image_url"` [String, nil] The service's photo, when it has one.
    # - `"category"` [Hash, nil] ({ServiceCategory})
    # - `"duration_minutes"` [Integer, nil] How long a booking of it lasts. 1440 for a rental by dates: `rental_terms` says how it is sold.
    # - `"rental_terms"` [Hash, nil] ({RentalTerms}) Set when it is rented by dates: it is booked by dates (`rental_starts` of its availability, `stay_units` of a booking) and not by the hour. Null for an appointment or a rental by the hour.
    # - `"price"` [Hash, nil] ({Money}) What it costs. With `rental_terms`, what one period of its `unit` costs; the ones in `other_rates` have their own price.
    # - `"scheduled_price"` [Hash, nil] ({ServiceScheduledPrice}) The next list price the business scheduled, which a booking for that day or later already pays. Null when none is scheduled.
    # - `"prepayment"` [Hash] ({ServicePrepayment}) What the business asks ahead to hold a time of this service.
    # - `"payment_methods"` [Array<String>] (each `"online"` | `"online_transfer"` | `"bank_transfer"`) The ways a customer can pay ahead at this location: what `payment_method` takes when creating a booking. Empty when the location takes no payment ahead.
    # - `"cancellation"` [Hash] ({ServiceCancellation}) The service's cancellation policy.
    # - `"requires_professional"` [Boolean] Whether a booking must say who attends it: send a `professional_id` when creating one.
    # - `"requires_resource"` [Boolean] Whether a booking takes one of the service's units. Send a `resource_id` to choose it; left out, the first free one is given.
    # - `"resources"` [Array<Hash>] (each {ServiceResourcesItem}) The units of the service that can be booked (courts, rooms); empty when it has none.
    # - `"updated_at"` [String] A moment in UTC, in ISO 8601.
    module Service; end

    # - `"object"` [String] (`"list"`)
    # - `"data"` [Array<Hash>] (each {Service})
    # - `"next_cursor"` [String, nil] Send it as `cursor` to read the next page. Null on the last page.
    module ServiceList; end

    # What a sync changed.
    #
    # - `"object"` [String] (`"service_sync"`)
    # - `"created"` [Integer] Services that did not exist.
    # - `"updated"` [Integer] Services that were changed.
    # - `"skipped"` [Integer] Services left as they were; each result says why.
    # - `"results"` [Array<Hash>] (each {ServiceSyncResult}) One per service sent, in the order they were sent.
    module ServiceSync; end

    # - `"services"` [Array<Hash>] (each {ServiceWrite}) From 1 to 50 services.
    module ServiceSyncRequest; end

    # - `"external_id"` [String]
    # - `"id"` [String, nil] The service's id in Wonkka; null when it was skipped.
    # - `"status"` [String] (`"created"` | `"updated"` | `"skipped"`)
    # - `"reason"` [String, nil] (`"name_duration_and_price_required"` | `"kind_cannot_change"` | `"external_id_taken"` | `"rejected"`) Why it was skipped. `name_duration_and_price_required`: the code is new and a service cannot be created without the three (a rental by dates needs no duration). `kind_cannot_change`: the `kind` sent is not the service's own. `external_id_taken`: something else of the location's catalog (a product, a class or a plan) already has that code. `rejected`: the business's own rules refused it; `detail` says why.
    # - `"detail"` [String, nil] With `rejected`, why, in the workspace's language and as the panel says it. With `created` or `updated`, set only when the service was saved but could not be withdrawn or brought back: why `active` was left as it was. Null otherwise.
    module ServiceSyncResult; end

    # The list price, in the minor unit. Required to create a service. With `rental_terms`, it is the price of one period of its `unit`; the ones in `other_rates` have their own.
    #
    # - `"amount"` [Integer]
    # - `"currency"` [String] Must be the workspace's currency.
    module ServiceWritePrice; end

    # The deposit, when `requirement` is `deposit`.
    #
    # - `"amount"` [Integer]
    # - `"currency"` [String] Must be the workspace's currency.
    module ServiceWritePrepaymentDeposit; end

    # What the business asks ahead to hold a time of this service.
    #
    # - `"requirement"` [String] (`"none"` | `"deposit"` | `"full"`) What a booking must pay ahead: nothing, a deposit, or the full price. Asking for money ahead needs a way to collect it online.
    # - `"deposit"` [Hash] ({ServiceWritePrepaymentDeposit}; may be left out) The deposit, when `requirement` is `deposit`.
    module ServiceWritePrepayment; end

    # - `"external_id"` [String] Your own code for the service. It decides which service is updated; a new code creates one.
    # - `"kind"` [String] (`"appointment"` | `"rental"`; may be left out) What a new service is: an appointment (the default) or something rented out, which one sent with `rental_terms` always is. A service never changes kind.
    # - `"name"` [String] (may be left out) Required to create a service.
    # - `"alternate_names"` [Array<String>] (may be left out) Other names customers use for it; the WhatsApp assistant understands them and its search finds it by them. Up to 8, 40 characters each. The list replaces the one stored, without repeats or the name itself; send it empty to clear them. Left out, they stay as they are.
    # - `"description"` [String] (may be left out)
    # - `"duration_minutes"` [Integer] (may be left out) How long a booking of it lasts. Required to create a service. A rental by dates (`rental_terms`) does not need it.
    # - `"price"` [Hash] ({ServiceWritePrice}; may be left out) The list price, in the minor unit. Required to create a service. With `rental_terms`, it is the price of one period of its `unit`; the ones in `other_rates` have their own.
    # - `"rental_terms"` [Hash, nil] ({RentalTermsWrite}; may be left out) Set to rent it by dates instead of by the hour: a cabin, a car. The object replaces the terms the rental had, except `other_rates`, which stay when they are left out. `null` goes back to renting it by the hour and needs `duration_minutes`. Left out, nothing changes. Bookings already made stay as they are.
    # - `"active"` [Boolean] (may be left out) `false` withdraws the service: it can no longer be booked, and its history stays. `true` brings it back.
    # - `"requires_professional"` [Boolean] (may be left out) Whether a booking must say who attends it. The location needs at least one professional for it.
    # - `"prepayment"` [Hash] ({ServiceWritePrepayment}; may be left out) What the business asks ahead to hold a time of this service.
    module ServiceWrite; end

    # One change of a product's count, said by difference.
    #
    # - `"id"` [String]
    # - `"object"` [String] (`"stock_adjustment"`)
    # - `"product_id"` [String]
    # - `"location_id"` [String]
    # - `"external_id"` [String, nil] Your own id for the adjustment, when you sent one.
    # - `"delta"` [Integer] Units that came in (positive) or went out (negative).
    # - `"stock"` [Integer] The product's count right after it.
    # - `"reason"` [String] (`"received"` | `"sold_elsewhere"` | `"damaged"` | `"correction"` | `"count"`)
    # - `"note"` [String, nil]
    # - `"source"` [String] (`"api"` | `"panel"`) Who made it: an API key, or someone of the team from the panel.
    # - `"created_at"` [String] A moment in UTC, in ISO 8601.
    module StockAdjustment; end

    # - `"object"` [String] (`"list"`)
    # - `"data"` [Array<Hash>] (each {StockAdjustment})
    # - `"next_cursor"` [String, nil] Send it as `cursor` to read the next page. Null on the last page.
    module StockAdjustmentList; end

    # - `"id"` [String]
    # - `"external_id"` [String, nil]
    # - `"name"` [String, nil]
    # - `"phone"` [String, nil]
    module SurveyResponseCustomer; end

    # - `"id"` [String]
    # - `"name"` [String]
    module SurveyResponseAboutItemService; end

    # - `"id"` [String]
    # - `"name"` [String]
    module SurveyResponseAboutItemProfessional; end

    # - `"type"` [String] (`"booking"` | `"rental"` | `"class"` | `"order"`)
    # - `"booking_id"` [String, nil] The booking or rental it is about.
    # - `"enrollment_id"` [String, nil] The class enrollment it is about.
    # - `"order_id"` [String, nil] The order it is about.
    # - `"service"` [Hash, nil] ({SurveyResponseAboutItemService})
    # - `"professional"` [Hash, nil] ({SurveyResponseAboutItemProfessional})
    # - `"ended_at"` [String] When the visit ended or the order was delivered.
    module SurveyResponseAboutItem; end

    # A customer's answer to a satisfaction survey.
    #
    # - `"id"` [String]
    # - `"object"` [String] (`"survey_response"`)
    # - `"location_id"` [String]
    # - `"kind"` [String] (`"service"` | `"agent"`) `service` asks how a visit or an order went; `agent` asks whether chatting with the assistant helped.
    # - `"rating"` [String] (`"great"` | `"good"` | `"poor"` | `"helpful"` | `"unhelpful"`) What the customer tapped: `great`, `good` or `poor` for a `service` survey; `helpful` or `unhelpful` for an `agent` one.
    # - `"comment"` [String, nil] What they wrote after rating, when they did.
    # - `"subject"` [String, nil] What the question named, as the customer read it.
    # - `"customer"` [Hash, nil] ({SurveyResponseCustomer})
    # - `"about"` [Array<Hash>] (each {SurveyResponseAboutItem}) What the survey asked about: one entry per visit or order it covered. Empty for an `agent` survey.
    # - `"conversation_id"` [String, nil] The conversation the customer answered in.
    # - `"asked_at"` [String] A moment in UTC, in ISO 8601.
    # - `"responded_at"` [String] A moment in UTC, in ISO 8601.
    module SurveyResponse; end

    # - `"object"` [String] (`"list"`)
    # - `"data"` [Array<Hash>] (each {SurveyResponse})
    # - `"next_cursor"` [String, nil] Send it as `cursor` to read the next page. Null on the last page.
    module SurveyResponseList; end

    # - `"starts_at"` [String] A moment in UTC, in ISO 8601.
    # - `"time"` [String] The same, on the location's clock.
    # - `"available"` [Boolean] Whether a table for them is free and a customer may still reserve that time.
    module TableAvailabilityTimesItem; end

    # When a group gets a table on a day.
    #
    # - `"object"` [String] (`"table_availability"`)
    # - `"location_id"` [String]
    # - `"date"` [String] The day, as `YYYY-MM-DD` in the location's time zone.
    # - `"guests"` [Integer]
    # - `"timezone"` [String] The time zone the location keeps its hours in.
    # - `"times"` [Array<Hash>] (each {TableAvailabilityTimesItem}) The day's times. Empty when the location is closed.
    module TableAvailability; end

    # - `"id"` [String]
    # - `"name"` [String]
    module TableBillTable; end

    # - `"id"` [String]
    # - `"name"` [String]
    module TableBillWaitersItem; end

    # - `"id"` [String]
    # - `"reference"` [String]
    # - `"total"` [Hash] ({Money})
    # - `"balance"` [Hash] ({Money})
    module TableBillOrdersItem; end

    # - `"requested_at"` [String] A moment in UTC, in ISO 8601.
    # - `"reason"` [String]
    module TableBillCall; end

    # What the people at a table owe, from when they sit until they leave.
    #
    # - `"id"` [String]
    # - `"object"` [String] (`"table_bill"`)
    # - `"location_id"` [String]
    # - `"status"` [String] (`"open"` | `"closed"`) `open` while people are at the table; `closed` once it was freed.
    # - `"table"` [Hash, nil] ({TableBillTable}) Where they sit. Null for a bill at no table, as one kept at the bar.
    # - `"name"` [String, nil] Who it is for, when it was opened at no table. It stays once they sit down.
    # - `"guests"` [Integer, nil] People at the table. Null until someone says.
    # - `"exempt_guests"` [Integer] Of them, those who pay no cover charge, such as children.
    # - `"waiters"` [Array<Hash>] (each {TableBillWaitersItem}) Who serves it, the first one first.
    # - `"orders"` [Array<Hash>] (each {TableBillOrdersItem}) The orders on it, oldest first, without the cancelled ones. Read one's items with `GET /orders/{id}`.
    # - `"discount_code"` [String, nil] The discount code all its orders are priced with.
    # - `"total"` [Hash] ({Money}) What its orders add up to, cover charge included.
    # - `"paid"` [Hash] ({Money}) What was collected of it, less what was given back.
    # - `"balance"` [Hash] ({Money}) What is still owed.
    # - `"tips"` [Hash] ({Money}) What was left as a tip. It is never part of `total`.
    # - `"call"` [Hash, nil] ({TableBillCall}) They asked for someone at the table, and for what. Null once attended.
    # - `"bill_requested_at"` [String, nil] When they asked for the bill.
    # - `"opened_at"` [String] A moment in UTC, in ISO 8601.
    # - `"closed_at"` [String, nil]
    # - `"created_at"` [String] A moment in UTC, in ISO 8601.
    # - `"updated_at"` [String] When the bill itself last changed. Its orders and their payments keep their own.
    module TableBill; end

    # - `"table_id"` [String] (may be left out) The table, from `GET /tables`. Leave it out and send `name` for a bill at no table.
    # - `"name"` [String] (may be left out) Who a bill at no table is for, as one kept at the bar. It has at least one letter. `moveTableBill` takes it to a table once they sit down.
    # - `"guests"` [Integer] (may be left out) People at the table, whom the cover charge counts.
    # - `"exempt_guests"` [Integer] (may be left out) Of them, those who pay no cover charge.
    # - `"waiter_ids"` [Array<String>] (may be left out) Who serves it, from `waiters` of `GET /dining-settings`.
    module TableBillCreate; end

    # - `"object"` [String] (`"list"`)
    # - `"data"` [Array<Hash>] (each {TableBill})
    # - `"next_cursor"` [String, nil] Send it as `cursor` to read the next page. Null on the last page.
    module TableBillList; end

    # - `"table_id"` [String] Where they sit now. A table with an open bill of its own joins it.
    module TableBillMove; end

    # - `"answer_id"` [String] The `id` of an answer of one of the product's `options`.
    # - `"quantity"` [Integer] (may be left out) How many units of the line take it. Left out, all of them.
    module TableBillOrderItemsItemAnswersItem; end

    # - `"product_id"` [String] The product's `id`, or `ext:` followed by your `external_id`.
    # - `"quantity"` [Integer]
    # - `"notes"` [String] (may be left out)
    # - `"answers"` [Array<Hash>] (each {TableBillOrderItemsItemAnswersItem}; may be left out) The answers to the product's `options`. An option left unanswered takes its default; a required one without a default must be answered.
    module TableBillOrderItemsItem; end

    # - `"external_id"` [String] (may be left out) Your own id for the order. Sending the same one again places nothing new and answers with the order already placed, so a retry is safe.
    # - `"customer_id"` [String] (may be left out) Who orders: the customer's `id`, or `ext:` followed by your `external_id`. Left out, nobody in particular.
    # - `"items"` [Array<Hash>] (each {TableBillOrderItemsItem})
    # - `"notes"` [String] (may be left out) For the kitchen, about the whole order.
    module TableBillOrder; end

    # What was collected, without the tip. Left out, it is everything the bill still owes. It pays the oldest orders first.
    #
    # - `"amount"` [Integer]
    # - `"currency"` [String]
    module TableBillPaymentAmount; end

    # - `"amount"` [Integer]
    # - `"currency"` [String]
    module TableBillPaymentTipAmount; end

    # What they left on top, kept apart from the sale.
    #
    # - `"amount"` [Hash] ({TableBillPaymentTipAmount})
    # - `"method"` [String] (`"cash"` | `"bank_transfer"` | `"card"` | `"other"`; may be left out) How the tip was left. Left out, like the payment.
    # - `"waiter_ids"` [Array<String>] (may be left out) Whose it is, shared in equal parts. Left out, of who serves the table; with nobody serving, the whole team's.
    module TableBillPaymentTip; end

    # - `"method"` [String] (`"cash"` | `"bank_transfer"` | `"card"` | `"other"`) How it was paid.
    # - `"amount"` [Hash] ({TableBillPaymentAmount}; may be left out) What was collected, without the tip. Left out, it is everything the bill still owes. It pays the oldest orders first.
    # - `"tip"` [Hash] ({TableBillPaymentTip}; may be left out) What they left on top, kept apart from the sale.
    # - `"close"` [Boolean] (may be left out) `true` frees the table once nothing is owed. Left out, it stays open.
    # - `"external_id"` [String] (may be left out) Your id for the payment. Sending the same one again records nothing new, so a retry is safe.
    # - `"note"` [String] (may be left out)
    module TableBillPayment; end

    # - `"guests"` [Integer] (may be left out) People at the table now. Their cover charges are added to the bill or taken off it.
    # - `"exempt_guests"` [Integer] (may be left out) Of them, those who pay no cover charge.
    # - `"waiter_ids"` [Array<String>] (may be left out) Who serves it from now on, all of them.
    # - `"bill_requested"` [Boolean] (may be left out) `true` tells the team the table asked for the bill; `false` that somebody took it.
    # - `"call_answered"` [Boolean] (may be left out) Somebody went to the table that was calling.
    module TableBillUpdate; end

    # - `"id"` [String]
    # - `"external_id"` [String, nil]
    # - `"name"` [String, nil]
    # - `"phone"` [String, nil]
    module TableReservationCustomer; end

    # - `"id"` [String]
    # - `"name"` [String]
    module TableReservationTable; end

    # - `"id"` [String]
    # - `"name"` [String]
    module TableReservationArea; end

    # - `"total"` [Hash] ({Money})
    # - `"paid"` [Hash] ({Money}) What the business collected and still keeps, online or by hand: everything collected less `refunded`.
    # - `"refunded"` [Hash] ({Money}) What was given back to the customer, of what they had paid.
    # - `"balance"` [Hash] ({Money}) What is still owed: `total` less everything collected, which is `paid` plus `refunded`, and never below 0. A refund does not reopen the debt: paid in full and then refunded in full, it reads `paid` 0, `refunded` the total and `balance` 0.
    module TableReservationDeposit; end

    # A table kept for a customer.
    #
    # - `"id"` [String]
    # - `"object"` [String] (`"table_reservation"`)
    # - `"reference"` [String] Its number, as the business and the customer read it.
    # - `"external_id"` [String, nil] Your own id for it, when your system made it. Use it to address the reservation as `ext:<external_id>`.
    # - `"location_id"` [String]
    # - `"status"` [String] (`"awaiting_deposit"` | `"confirmed"` | `"seated"` | `"no_show"` | `"canceled"`) `awaiting_deposit` waits for the customer to pay to keep the table, until `expires_at`; `confirmed` keeps it; `seated` arrived; `no_show` did not come; `canceled` will not happen.
    # - `"customer"` [Hash] ({TableReservationCustomer})
    # - `"guests"` [Integer]
    # - `"starts_at"` [String] A moment in UTC, in ISO 8601.
    # - `"ends_at"` [String] Until when the table is kept for them.
    # - `"table"` [Hash, nil] ({TableReservationTable}) The table the team gave them. Null: any that is free when they come.
    # - `"area"` [Hash, nil] ({TableReservationArea}) The part of the room they asked for. Null: any.
    # - `"notes"` [String, nil]
    # - `"deposit"` [Hash, nil] ({TableReservationDeposit}) What they pay to keep the table, taken off their bill. Null when nothing was asked.
    # - `"bill_id"` [String, nil] The table bill opened when they sat down.
    # - `"source"` [String] (`"whatsapp"` | `"dashboard"` | `"counter"` | `"import"` | `"api"` | `"system"`) Where it came from: WhatsApp, the panel (`dashboard`) or this API, mostly.
    # - `"expires_at"` [String, nil] Until when the deposit can be paid.
    # - `"seated_at"` [String, nil]
    # - `"no_show_at"` [String, nil]
    # - `"canceled_at"` [String, nil]
    # - `"created_at"` [String] A moment in UTC, in ISO 8601.
    # - `"updated_at"` [String] A moment in UTC, in ISO 8601.
    module TableReservation; end

    # - `"notify_customer"` [Boolean] (may be left out) Whether the customer is told on WhatsApp. Left out, they are.
    module TableReservationCancel; end

    # - `"external_id"` [String] (may be left out) Your own id for the reservation. Sending the same one again makes nothing new and answers with the one already made, so a retry is safe.
    # - `"customer_id"` [String] Who it is for: the customer's `id`, or `ext:` followed by your `external_id`. Create the customer first with `PUT /customers/{id}`.
    # - `"starts_at"` [String] When they come, in ISO 8601: one of the times of `GET /table-availability`.
    # - `"guests"` [Integer]
    # - `"table_id"` [String] (may be left out) A table for them, from `GET /tables`. Left out, any that is free when they come.
    # - `"area_id"` [String] (may be left out) The part of the room they asked for, from `areas` of `GET /dining-settings`. Left out, any.
    # - `"notes"` [String] (may be left out) What they asked for.
    # - `"notify_customer"` [Boolean] (may be left out) Whether the customer is told on WhatsApp. Left out, they are.
    # - `"override_rules"` [Boolean] (may be left out) For a system the team operates: `true` reserves as the team can, over a full room, outside the hours and past what customers may reserve on their own. Left out, `false`.
    module TableReservationCreate; end

    # - `"object"` [String] (`"list"`)
    # - `"data"` [Array<Hash>] (each {TableReservation})
    # - `"next_cursor"` [String, nil] Send it as `cursor` to read the next page. Null on the last page.
    module TableReservationList; end

    # - `"table_id"` [String] The table they sit at.
    # - `"join"` [Boolean] (may be left out) `true` sits them at a table that is taken, on its bill. Left out, a taken table is refused.
    module TableReservationSeat; end

    # - `"starts_at"` [String] (may be left out) When they come now, in ISO 8601.
    # - `"guests"` [Integer] (may be left out)
    # - `"table_id"` [String, nil] (may be left out) Another table for them; `null` leaves it for when they come.
    # - `"area_id"` [String, nil] (may be left out) Another part of the room; `null` is any.
    # - `"notes"` [String, nil] (may be left out) What they asked for; `null` clears it.
    # - `"notify_customer"` [Boolean] (may be left out) Whether a customer whose time changed is told on WhatsApp. Left out, they are.
    # - `"override_rules"` [Boolean] (may be left out) For a system the team operates: `true` reserves as the team can, over a full room, outside the hours and past what customers may reserve on their own. Left out, `false`.
    module TableReservationUpdate; end

    # The event it carries. Read it whole from the events feed by its `id`.
    #
    # - `"id"` [String]
    # - `"type"` [String]
    module WebhookDeliveryEvent; end

    # One event on its way to one of your endpoints.
    #
    # - `"id"` [String]
    # - `"object"` [String] (`"webhook_delivery"`)
    # - `"event"` [Hash] ({WebhookDeliveryEvent}) The event it carries. Read it whole from the events feed by its `id`.
    # - `"status"` [String] (`"pending"` | `"delivered"` | `"failed"`) `delivered` once your endpoint answered with a 2xx; `pending` while it waits for its first try or for the next one after a failure; `failed` when every try failed and Wonkka gave up.
    # - `"attempts"` [Integer] How many times it was sent, the ones you asked for included. Wonkka tries at once and then, while the endpoint does not answer 2xx, after 1, 5 and 30 minutes and 2, 6 and 24 hours; a try you ask for uses none of those up.
    # - `"response_status"` [Integer, nil] The HTTP status your endpoint answered the last try with. Null before the first try and when it could not be reached.
    # - `"error"` [String, nil] Why the last try failed: `timeout` (no answer in 10 seconds), `unreachable`, `http_<status>`, `endpoint_disabled` or `event_gone` (there was nothing left to send). Null when it has not failed.
    # - `"next_attempt_at"` [String, nil] When it is tried next. Null once it was delivered or given up.
    # - `"delivered_at"` [String, nil]
    # - `"created_at"` [String] A moment in UTC, in ISO 8601.
    module WebhookDelivery; end

    # - `"object"` [String] (`"list"`)
    # - `"data"` [Array<Hash>] (each {WebhookDelivery})
    # - `"next_cursor"` [String, nil] Send it as `cursor` to read the next page. Null on the last page.
    module WebhookDeliveryList; end

    # A URL of yours that Wonkka sends the workspace's events to. An endpoint made through the API is switched off when the key or connection that made it is revoked.
    #
    # - `"id"` [String]
    # - `"object"` [String] (`"webhook_endpoint"`)
    # - `"name"` [String]
    # - `"url"` [String]
    # - `"events"` [Array<String>] (each `"order.created"` | `"order.updated"` | `"order.overdue"` | `"order_intake.updated"` | `"product.created"` | `"product.updated"` | `"product.deleted"` | `"product.stock_changed"` | `"table_bill.opened"` | `"table_bill.updated"` | `"table_bill.closed"` | `"table_reservation.created"` | `"table_reservation.updated"` | `"booking.created"` | `"booking.updated"` | `"class_session.created"` | `"class_session.updated"` | `"enrollment.created"` | `"enrollment.updated"` | `"enrollment.waitlist_offered"` | `"membership.created"` | `"membership.updated"` | `"membership.payment_due"` | `"membership.payment_paid"` | `"membership.expired"` | `"membership.plan_change_requested"` | `"membership.renewal_requested"` | `"check_in.created"` | `"work_order.created"` | `"work_order.updated"` | `"asset.created"` | `"asset.updated"` | `"service.created"` | `"service.updated"` | `"professional.created"` | `"professional.updated"` | `"block.created"` | `"block.deleted"` | `"customer.created"` | `"customer.updated"` | `"record.completed"` | `"conversation.handoff_requested"` | `"conversation.resolved"` | `"message.received"` | `"survey.responded"` | `"payment.created"` | `"payment.paid"` | `"payment.failed"` | `"payment.expired"` | `"payment.canceled"` | `"payment.refunded"` | `"payment.review_required"` | `"payment.disputed"` | `"invoice.issued"` | `"credit_note.issued"`) The event types it hears about. Empty, for an endpoint made in the panel, is every event except `message.received` and `record.completed`.
    # - `"location_id"` [String, nil] The location it is held to when a key held to one location made it: it then hears only that location's events and workspace-level ones. Null: every location.
    # - `"status"` [String] (`"active"` | `"failing"` | `"disabled"`) `active` receives events; `failing` did not answer the last ones and is still tried; `disabled` receives nothing, switched off by you or after failing for days.
    # - `"last_delivered_at"` [String, nil]
    # - `"failing_since"` [String, nil]
    # - `"created_at"` [String] A moment in UTC, in ISO 8601.
    module WebhookEndpoint; end

    # - `"name"` [String] What you call it.
    # - `"url"` [String] A public `https` address of yours.
    # - `"events"` [Array<String>] (each `"order.created"` | `"order.updated"` | `"order.overdue"` | `"order_intake.updated"` | `"product.created"` | `"product.updated"` | `"product.deleted"` | `"product.stock_changed"` | `"table_bill.opened"` | `"table_bill.updated"` | `"table_bill.closed"` | `"table_reservation.created"` | `"table_reservation.updated"` | `"booking.created"` | `"booking.updated"` | `"class_session.created"` | `"class_session.updated"` | `"enrollment.created"` | `"enrollment.updated"` | `"enrollment.waitlist_offered"` | `"membership.created"` | `"membership.updated"` | `"membership.payment_due"` | `"membership.payment_paid"` | `"membership.expired"` | `"membership.plan_change_requested"` | `"membership.renewal_requested"` | `"check_in.created"` | `"work_order.created"` | `"work_order.updated"` | `"asset.created"` | `"asset.updated"` | `"service.created"` | `"service.updated"` | `"professional.created"` | `"professional.updated"` | `"block.created"` | `"block.deleted"` | `"customer.created"` | `"customer.updated"` | `"record.completed"` | `"conversation.handoff_requested"` | `"conversation.resolved"` | `"message.received"` | `"survey.responded"` | `"payment.created"` | `"payment.paid"` | `"payment.failed"` | `"payment.expired"` | `"payment.canceled"` | `"payment.refunded"` | `"payment.review_required"` | `"payment.disputed"` | `"invoice.issued"` | `"credit_note.issued"`; may be left out) The event types it hears about. The key must be able to read each one: an event needs the read scope of what it is about, and naming one the key cannot read answers `auth.insufficient_scope`. Empty is every event the key may read, written out in the answer's `events`, except `message.received` and `record.completed`, which have to be named.
    module WebhookEndpointCreate; end

    # A new webhook endpoint, with its signing secret.
    #
    # - `"id"` [String]
    # - `"object"` [String] (`"webhook_endpoint"`)
    # - `"name"` [String]
    # - `"url"` [String]
    # - `"events"` [Array<String>] (each `"order.created"` | `"order.updated"` | `"order.overdue"` | `"order_intake.updated"` | `"product.created"` | `"product.updated"` | `"product.deleted"` | `"product.stock_changed"` | `"table_bill.opened"` | `"table_bill.updated"` | `"table_bill.closed"` | `"table_reservation.created"` | `"table_reservation.updated"` | `"booking.created"` | `"booking.updated"` | `"class_session.created"` | `"class_session.updated"` | `"enrollment.created"` | `"enrollment.updated"` | `"enrollment.waitlist_offered"` | `"membership.created"` | `"membership.updated"` | `"membership.payment_due"` | `"membership.payment_paid"` | `"membership.expired"` | `"membership.plan_change_requested"` | `"membership.renewal_requested"` | `"check_in.created"` | `"work_order.created"` | `"work_order.updated"` | `"asset.created"` | `"asset.updated"` | `"service.created"` | `"service.updated"` | `"professional.created"` | `"professional.updated"` | `"block.created"` | `"block.deleted"` | `"customer.created"` | `"customer.updated"` | `"record.completed"` | `"conversation.handoff_requested"` | `"conversation.resolved"` | `"message.received"` | `"survey.responded"` | `"payment.created"` | `"payment.paid"` | `"payment.failed"` | `"payment.expired"` | `"payment.canceled"` | `"payment.refunded"` | `"payment.review_required"` | `"payment.disputed"` | `"invoice.issued"` | `"credit_note.issued"`) The event types it hears about. Empty, for an endpoint made in the panel, is every event except `message.received` and `record.completed`.
    # - `"location_id"` [String, nil] The location it is held to when a key held to one location made it: it then hears only that location's events and workspace-level ones. Null: every location.
    # - `"status"` [String] (`"active"` | `"failing"` | `"disabled"`) `active` receives events; `failing` did not answer the last ones and is still tried; `disabled` receives nothing, switched off by you or after failing for days.
    # - `"last_delivered_at"` [String, nil]
    # - `"failing_since"` [String, nil]
    # - `"created_at"` [String] A moment in UTC, in ISO 8601.
    # - `"secret"` [String] What signs every event sent to the endpoint. It is shown this once: keep it to check each signature.
    module WebhookEndpointCreated; end

    # - `"id"` [String]
    # - `"object"` [String] (`"webhook_endpoint"`)
    # - `"deleted"` [Boolean]
    module WebhookEndpointDeleted; end

    # - `"object"` [String] (`"list"`)
    # - `"data"` [Array<Hash>] (each {WebhookEndpoint})
    # - `"next_cursor"` [String, nil] Send it as `cursor` to read the next page. Null on the last page.
    module WebhookEndpointList; end

    # - `"enabled"` [Boolean] (may be left out) `false` switches it off; `true` switches it back on with a clean record.
    # - `"events"` [Array<String>] (each `"order.created"` | `"order.updated"` | `"order.overdue"` | `"order_intake.updated"` | `"product.created"` | `"product.updated"` | `"product.deleted"` | `"product.stock_changed"` | `"table_bill.opened"` | `"table_bill.updated"` | `"table_bill.closed"` | `"table_reservation.created"` | `"table_reservation.updated"` | `"booking.created"` | `"booking.updated"` | `"class_session.created"` | `"class_session.updated"` | `"enrollment.created"` | `"enrollment.updated"` | `"enrollment.waitlist_offered"` | `"membership.created"` | `"membership.updated"` | `"membership.payment_due"` | `"membership.payment_paid"` | `"membership.expired"` | `"membership.plan_change_requested"` | `"membership.renewal_requested"` | `"check_in.created"` | `"work_order.created"` | `"work_order.updated"` | `"asset.created"` | `"asset.updated"` | `"service.created"` | `"service.updated"` | `"professional.created"` | `"professional.updated"` | `"block.created"` | `"block.deleted"` | `"customer.created"` | `"customer.updated"` | `"record.completed"` | `"conversation.handoff_requested"` | `"conversation.resolved"` | `"message.received"` | `"survey.responded"` | `"payment.created"` | `"payment.paid"` | `"payment.failed"` | `"payment.expired"` | `"payment.canceled"` | `"payment.refunded"` | `"payment.review_required"` | `"payment.disputed"` | `"invoice.issued"` | `"credit_note.issued"`; may be left out) The event types it hears about. The key must be able to read each one: an event needs the read scope of what it is about, and naming one the key cannot read answers `auth.insufficient_scope`. Empty is every event the key may read, written out in the answer's `events`, except `message.received` and `record.completed`, which have to be named.
    module WebhookEndpointUpdate; end

    # How an endpoint answered a test event.
    #
    # - `"object"` [String] (`"webhook_test"`)
    # - `"delivered"` [Boolean] Whether your endpoint answered with a 2xx.
    # - `"status"` [Integer, nil] The HTTP status your endpoint answered. Null when it could not be reached in time.
    module WebhookTest; end

    # The board column it is in.
    #
    # - `"id"` [String]
    # - `"name"` [String]
    # - `"kind"` [String] (`"requested"` | `"received"` | `"diagnosis"` | `"quote"` | `"in_progress"` | `"waiting"` | `"ready"` | `"delivered"` | `"canceled"`)
    module WorkOrderStage; end

    # - `"id"` [String]
    # - `"external_id"` [String, nil]
    # - `"name"` [String, nil]
    # - `"phone"` [String, nil]
    module WorkOrderCustomer; end

    # - `"id"` [String]
    # - `"title"` [String]
    # - `"kind"` [String]
    module WorkOrderAsset; end

    # Where its quote stands.
    #
    # - `"status"` [String] (`"draft"` | `"sent"` | `"partial"` | `"answered"`) `draft` before a quote is sent; then `sent`, `partial` while some items wait for an answer, and `answered`.
    # - `"revision"` [Integer] How many quotes were sent. 0 before the first.
    # - `"sent_at"` [String, nil]
    # - `"answered_at"` [String, nil]
    module WorkOrderQuote; end

    # Its money. It is collected and invoiced like an order: its payments name it in `pays`.
    #
    # - `"approved"` [Hash] ({Money}) What the customer approved: what is charged.
    # - `"pending"` [Hash] ({Money})
    # - `"declined"` [Hash] ({Money})
    # - `"paid"` [Hash] ({Money})
    # - `"balance"` [Hash] ({Money}) What is left to pay of `approved`.
    module WorkOrderTotals; end

    # What the business does to a customer's asset, from drop-off to pick-up: its stage on the board, its parts and labour, the customer's answers to its quote and what is paid.
    #
    # - `"id"` [String]
    # - `"object"` [String] (`"work_order"`)
    # - `"reference"` [String]
    # - `"location_id"` [String]
    # - `"status"` [String] (`"open"` | `"delivered"` | `"canceled"`) `open` until it enters a `delivered` or `canceled` stage.
    # - `"stage"` [Hash] ({WorkOrderStage}) The board column it is in.
    # - `"revision"` [Integer] Goes up by one on every stage move. Send it to `POST /work-orders/{id}/move` so a move never overwrites a newer one.
    # - `"customer"` [Hash] ({WorkOrderCustomer})
    # - `"asset"` [Hash] ({WorkOrderAsset})
    # - `"booking_id"` [String, nil] The booking it came with: the drop-off, or the visit to the customer.
    # - `"reading"` [Integer, nil] The asset's reading at this visit.
    # - `"problem"` [String, nil] What the customer said is wrong.
    # - `"diagnosis"` [String, nil]
    # - `"promised_at"` [String, nil] When the business promised it would be ready.
    # - `"quote"` [Hash] ({WorkOrderQuote}) Where its quote stands.
    # - `"items"` [Array<Hash>] (each {WorkOrderItem})
    # - `"totals"` [Hash] ({WorkOrderTotals}) Its money. It is collected and invoiced like an order: its payments name it in `pays`.
    # - `"operation_id"` [String]
    # - `"created_at"` [String] A moment in UTC, in ISO 8601.
    # - `"updated_at"` [String] A moment in UTC, in ISO 8601.
    # - `"stage_changed_at"` [String] A moment in UTC, in ISO 8601.
    # - `"delivered_at"` [String, nil]
    # - `"canceled_at"` [String, nil]
    module WorkOrder; end

    # An asset the customer brings for the first time: it is created with the work order.
    #
    # - `"kind_id"` [String]
    # - `"values"` [Object] Its values, by the `id` of each field of its kind. Fields the kind does not have are left out.
    # - `"notes"` [String, nil] (may be left out)
    module WorkOrderCreateAsset; end

    # Send `asset_id` or `asset`, one of them.
    #
    # - `"location_id"` [String] (may be left out) The location it is for. Required only when the workspace has several locations and the API key is not limited to one.
    # - `"customer_id"` [String] Who brought it: the customer's `id`, or `ext:` followed by your `external_id`.
    # - `"asset_id"` [String] (may be left out) One of the customer's assets. Send it or `asset`.
    # - `"asset"` [Hash] ({WorkOrderCreateAsset}; may be left out) An asset the customer brings for the first time: it is created with the work order.
    # - `"problem"` [String, nil] (may be left out)
    # - `"reading"` [Integer, nil] (may be left out)
    # - `"promised_at"` [String, nil] (may be left out)
    # - `"booking_id"` [String, nil] (may be left out) The drop-off booking it comes from.
    module WorkOrderCreate; end

    # The customer's answers the team heard another way (in person, on a call), by item `id`.
    #
    # - `"approve"` [Array<String>] (may be left out)
    # - `"decline"` [Array<String>] (may be left out)
    # - `"pending"` [Array<String>] (may be left out) Items to ask about again.
    module WorkOrderDecisions; end

    # A part or labour line.
    #
    # - `"id"` [String]
    # - `"kind"` [String] (`"part"` | `"labour"`) A `part` is a product; `labour` is a service.
    # - `"product_id"` [String, nil] The product or service of the catalog it is, when it is one. A part that counts stock leaves it when the work order is delivered.
    # - `"name"` [String]
    # - `"quantity"` [Integer]
    # - `"unit_price"` [Hash] ({Money})
    # - `"total"` [Hash] ({Money})
    # - `"decision"` [String] (`"pending"` | `"approved"` | `"declined"`) The customer's answer. Only `approved` items are charged; one changed after its quote went out is `pending` again.
    # - `"decided_by"` [String, nil] (`"customer"` | `"team"`) Who answered: the customer on WhatsApp, or the team for them.
    # - `"decided_at"` [String, nil]
    # - `"quote_revision"` [Integer, nil] The quote it was sent in. Null until it is.
    module WorkOrderItem; end

    # - `"kind"` [String] (`"part"` | `"labour"`)
    # - `"product_id"` [String, nil] (may be left out) The product (a part) or service (labour) of the catalog. Left out or null: a line written freely.
    # - `"name"` [String]
    # - `"quantity"` [Integer]
    # - `"unit_price"` [Integer] In the currency's minor unit.
    module WorkOrderItemCreate; end

    # - `"item_id"` [String]
    module WorkOrderItemDelete; end

    # The whole line as it should be. Changing its name, quantity or price after its quote went out makes it `pending` again.
    #
    # - `"item_id"` [String]
    # - `"kind"` [String] (`"part"` | `"labour"`)
    # - `"product_id"` [String, nil] (may be left out) The product (a part) or service (labour) of the catalog. Left out or null: a line written freely.
    # - `"name"` [String]
    # - `"quantity"` [Integer]
    # - `"unit_price"` [Integer] In the currency's minor unit.
    module WorkOrderItemUpdate; end

    # - `"object"` [String] (`"list"`)
    # - `"data"` [Array<Hash>] (each {WorkOrder})
    # - `"next_cursor"` [String, nil] Send it as `cursor` to read the next page. Null on the last page.
    module WorkOrderList; end

    # - `"stage_id"` [String]
    # - `"revision"` [Integer] (may be left out) The `revision` you read. When the work order moved since, nothing changes and the answer is `work_order.stale`. Left out: it moves whatever happened before.
    # - `"notify_customer"` [Boolean] (may be left out) `false` keeps the customer from being told, even when the stage notifies.
    module WorkOrderMove; end

    # What was collected. Left out, it is everything the work order still owes.
    #
    # - `"amount"` [Integer]
    # - `"currency"` [String]
    module WorkOrderPaymentAmount; end

    # - `"method"` [String] (`"cash"` | `"bank_transfer"` | `"card"` | `"other"`) How the customer paid.
    # - `"amount"` [Hash] ({WorkOrderPaymentAmount}; may be left out) What was collected. Left out, it is everything the work order still owes.
    # - `"external_id"` [String] (may be left out) Your id for the payment. Sending the same one again records nothing new, so a retry is safe.
    # - `"note"` [String] (may be left out)
    # - `"notify_customer"` [Boolean] (may be left out) Whether the customer gets the receipt on WhatsApp. Left out, the business's own rule decides.
    module WorkOrderPayment; end

    # - `"object"` [String] (`"list"`)
    # - `"data"` [Array<Hash>] (each {WorkOrderStage})
    # - `"next_cursor"` [String, nil] Send it as `cursor` to read the next page. Null on the last page.
    module WorkOrderStageList; end

    # A field left out keeps its value and `null` clears it.
    #
    # - `"problem"` [String, nil] (may be left out)
    # - `"diagnosis"` [String, nil] (may be left out)
    # - `"reading"` [Integer, nil] (may be left out)
    # - `"promised_at"` [String, nil] (may be left out)
    module WorkOrderUpdate; end


    module DeleteProductBody; end


    module CancelGiftCardBody; end


    module CancelRecordRequestBody; end


    module HoldConversationBody; end


    module ReleaseConversationBody; end


    module ResolveConversationBody; end


    module DeleteBlockBody; end


    module DeleteHoursChangeBody; end


    module ResumeMembershipBody; end


    module CancelPaymentRequestBody; end


    module CancelLiveChargeBody; end


    module CloseTableBillBody; end


    module MarkTableReservationNoShowBody; end


    module SendWorkOrderQuoteBody; end


    module DeleteWebhookEndpointBody; end


    module SendTestWebhookBody; end


    module RetryWebhookDeliveryBody; end
  end
end
