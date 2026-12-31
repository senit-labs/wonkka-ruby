# frozen_string_literal: true

# Generated from the API contract by sdks/generators/ruby.ts. Do not edit:
# change the contract and run the SDK test with -u.

module Wonkka
  # A method per endpoint, grouped by resource. Reach them through a
  # {Client}: `client.products.list`.
  module Resources
    class Account
      # @api private
      def initialize(transport)
        @transport = transport
      end

      # Retrieve the account.
      #
      # @return [Hash] {Types::Account}
      # @raise [Wonkka::Error] when the API refuses the request
      def retrieve
        @transport.request("GET", "/account")
      end
    end

    class Locations
      # @api private
      def initialize(transport)
        @transport = transport
      end

      # List locations.
      #
      # @param limit [Integer, nil]
      # @param cursor [String, nil]
      # @return [Hash] {Types::LocationList}
      # @raise [Wonkka::Error] when the API refuses the request
      def list(limit: nil, cursor: nil)
        @transport.request(
          "GET",
          "/locations",
          query: { "limit" => limit, "cursor" => cursor }
        )
      end
    end

    class Products
      # @api private
      def initialize(transport)
        @transport = transport
      end

      # List products.
      #
      # @param limit [Integer, nil]
      # @param cursor [String, nil]
      # @param location_id [String, nil]
      # @param active [Boolean, nil]
      # @param updated_after [String, nil]
      # @param category_id [String, nil]
      # @param kind [String, nil] `"item"` | `"family"` | `"bundle"`
      # @param parent_id [String, nil]
      # @return [Hash] {Types::ProductList}
      # @raise [Wonkka::Error] when the API refuses the request
      def list(limit: nil, cursor: nil, location_id: nil, active: nil, updated_after: nil, category_id: nil, kind: nil, parent_id: nil)
        @transport.request(
          "GET",
          "/products",
          query: { "limit" => limit, "cursor" => cursor, "location_id" => location_id, "active" => active, "updated_after" => updated_after, "category_id" => category_id, "kind" => kind, "parent_id" => parent_id }
        )
      end

      # Retrieve a product.
      #
      # @param id [String]
      # @param location_id [String, nil]
      # @return [Hash] {Types::Product}
      # @raise [Wonkka::Error] when the API refuses the request
      def retrieve(id, location_id: nil)
        @transport.request(
          "GET",
          "/products/#{Transport.escape(id)}",
          query: { "location_id" => location_id }
        )
      end

      # Sync products.
      #
      # @param body [Hash] {Types::ProductSyncRequest}
      # @param location_id [String, nil]
      # @return [Hash] {Types::ProductSync}
      # @raise [Wonkka::Error] when the API refuses the request
      def sync(body, location_id: nil)
        @transport.request(
          "POST",
          "/products/batch",
          query: { "location_id" => location_id },
          body: body
        )
      end

      # Delete a product.
      #
      # @param id [String]
      # @param body [Hash] {Types::DeleteProductBody}
      # @param location_id [String, nil]
      # @return [Hash] {Types::ProductDeleted}
      # @raise [Wonkka::Error] when the API refuses the request
      def delete(id, body, location_id: nil)
        @transport.request(
          "POST",
          "/products/#{Transport.escape(id)}/delete",
          query: { "location_id" => location_id },
          body: body
        )
      end

      # Adjust a product's stock.
      #
      # @param id [String]
      # @param body [Hash] {Types::ProductStockAdjustRequest}
      # @param location_id [String, nil]
      # @return [Hash] {Types::Product}
      # @raise [Wonkka::Error] when the API refuses the request
      def adjust_stock(id, body, location_id: nil)
        @transport.request(
          "POST",
          "/products/#{Transport.escape(id)}/stock",
          query: { "location_id" => location_id },
          body: body
        )
      end

      # List a product's stock adjustments.
      #
      # @param id [String]
      # @param limit [Integer, nil]
      # @param cursor [String, nil]
      # @param location_id [String, nil]
      # @return [Hash] {Types::StockAdjustmentList}
      # @raise [Wonkka::Error] when the API refuses the request
      def list_stock_adjustments(id, limit: nil, cursor: nil, location_id: nil)
        @transport.request(
          "GET",
          "/products/#{Transport.escape(id)}/stock-adjustments",
          query: { "limit" => limit, "cursor" => cursor, "location_id" => location_id }
        )
      end

      # Mark products as sold out or available.
      #
      # @param body [Hash] {Types::ProductAvailabilityRequest}
      # @param location_id [String, nil]
      # @return [Hash] {Types::ProductAvailabilityList}
      # @raise [Wonkka::Error] when the API refuses the request
      def set_availability(body, location_id: nil)
        @transport.request(
          "POST",
          "/products/availability",
          query: { "location_id" => location_id },
          body: body
        )
      end

      # Mark option answers sold out or back.
      #
      # @param body [Hash] {Types::OptionAnswerAvailabilityRequest}
      # @param location_id [String, nil]
      # @return [Hash] {Types::OptionAnswerAvailabilityList}
      # @raise [Wonkka::Error] when the API refuses the request
      def set_option_answers_availability(body, location_id: nil)
        @transport.request(
          "POST",
          "/product-options/availability",
          query: { "location_id" => location_id },
          body: body
        )
      end

      # Sync a product's options.
      #
      # @param id [String]
      # @param body [Hash] {Types::ProductOptionsSyncRequest}
      # @param location_id [String, nil]
      # @return [Hash] {Types::Product}
      # @raise [Wonkka::Error] when the API refuses the request
      def sync_options(id, body, location_id: nil)
        @transport.request(
          "PUT",
          "/products/#{Transport.escape(id)}/options",
          query: { "location_id" => location_id },
          body: body
        )
      end

      # List categories.
      #
      # @param limit [Integer, nil]
      # @param cursor [String, nil]
      # @param location_id [String, nil]
      # @return [Hash] {Types::CategoryList}
      # @raise [Wonkka::Error] when the API refuses the request
      def list_categories(limit: nil, cursor: nil, location_id: nil)
        @transport.request(
          "GET",
          "/categories",
          query: { "limit" => limit, "cursor" => cursor, "location_id" => location_id }
        )
      end
    end

    class Discounts
      # @api private
      def initialize(transport)
        @transport = transport
      end

      # List promotions.
      #
      # @param limit [Integer, nil]
      # @param cursor [String, nil]
      # @param location_id [String, nil]
      # @return [Hash] {Types::PromotionList}
      # @raise [Wonkka::Error] when the API refuses the request
      def list_promotions(limit: nil, cursor: nil, location_id: nil)
        @transport.request(
          "GET",
          "/promotions",
          query: { "limit" => limit, "cursor" => cursor, "location_id" => location_id }
        )
      end

      # List discount codes.
      #
      # @param limit [Integer, nil]
      # @param cursor [String, nil]
      # @param location_id [String, nil]
      # @return [Hash] {Types::DiscountCodeList}
      # @raise [Wonkka::Error] when the API refuses the request
      def list_codes(limit: nil, cursor: nil, location_id: nil)
        @transport.request(
          "GET",
          "/discount-codes",
          query: { "limit" => limit, "cursor" => cursor, "location_id" => location_id }
        )
      end

      # Create a discount code.
      #
      # @param body [Hash] {Types::DiscountCodeCreate}
      # @param location_id [String, nil]
      # @return [Hash] {Types::DiscountCode}
      # @raise [Wonkka::Error] when the API refuses the request
      def create_code(body, location_id: nil)
        @transport.request(
          "POST",
          "/discount-codes",
          query: { "location_id" => location_id },
          body: body
        )
      end

      # Check a discount code.
      #
      # @param body [Hash] {Types::DiscountCodeValidate}
      # @param location_id [String, nil]
      # @return [Hash] {Types::DiscountCodeValidation}
      # @raise [Wonkka::Error] when the API refuses the request
      def validate_code(body, location_id: nil)
        @transport.request(
          "POST",
          "/discount-codes/validate",
          query: { "location_id" => location_id },
          body: body
        )
      end

      # List loyalty cards.
      #
      # @param limit [Integer, nil]
      # @param cursor [String, nil]
      # @param location_id [String, nil]
      # @return [Hash] {Types::LoyaltyProgramList}
      # @raise [Wonkka::Error] when the API refuses the request
      def list_loyalty_programs(limit: nil, cursor: nil, location_id: nil)
        @transport.request(
          "GET",
          "/loyalty-programs",
          query: { "limit" => limit, "cursor" => cursor, "location_id" => location_id }
        )
      end

      # Retrieve a customer's loyalty cards.
      #
      # @param id [String]
      # @param location_id [String, nil]
      # @return [Hash] {Types::CustomerLoyalty}
      # @raise [Wonkka::Error] when the API refuses the request
      def retrieve_customer_loyalty(id, location_id: nil)
        @transport.request(
          "GET",
          "/customers/#{Transport.escape(id)}/loyalty",
          query: { "location_id" => location_id }
        )
      end

      # List gift cards.
      #
      # @param limit [Integer, nil]
      # @param cursor [String, nil]
      # @param location_id [String, nil]
      # @param customer_id [String, nil]
      # @return [Hash] {Types::GiftCardList}
      # @raise [Wonkka::Error] when the API refuses the request
      def list_gift_cards(limit: nil, cursor: nil, location_id: nil, customer_id: nil)
        @transport.request(
          "GET",
          "/gift-cards",
          query: { "limit" => limit, "cursor" => cursor, "location_id" => location_id, "customer_id" => customer_id }
        )
      end

      # Retrieve a gift card.
      #
      # @param id [String]
      # @return [Hash] {Types::GiftCard}
      # @raise [Wonkka::Error] when the API refuses the request
      def retrieve_gift_card(id)
        @transport.request("GET", "/gift-cards/#{Transport.escape(id)}")
      end

      # Sell a gift card.
      #
      # @param body [Hash] {Types::GiftCardCreate}
      # @param location_id [String, nil]
      # @return [Hash] {Types::GiftCard}
      # @raise [Wonkka::Error] when the API refuses the request
      def create_gift_card(body, location_id: nil)
        @transport.request(
          "POST",
          "/gift-cards",
          query: { "location_id" => location_id },
          body: body
        )
      end

      # Cancel a gift card.
      #
      # @param id [String]
      # @param body [Hash] {Types::CancelGiftCardBody}
      # @return [Hash] {Types::GiftCard}
      # @raise [Wonkka::Error] when the API refuses the request
      def cancel_gift_card(id, body)
        @transport.request(
          "POST",
          "/gift-cards/#{Transport.escape(id)}/cancel",
          body: body
        )
      end
    end

    class Customers
      # @api private
      def initialize(transport)
        @transport = transport
      end

      # List customers.
      #
      # @param limit [Integer, nil]
      # @param cursor [String, nil]
      # @param phone [String, nil]
      # @param email [String, nil]
      # @param document_number [String, nil]
      # @param external_id [String, nil]
      # @param updated_after [String, nil]
      # @param query [String, nil]
      # @return [Hash] {Types::CustomerList}
      # @raise [Wonkka::Error] when the API refuses the request
      def list(limit: nil, cursor: nil, phone: nil, email: nil, document_number: nil, external_id: nil, updated_after: nil, query: nil)
        @transport.request(
          "GET",
          "/customers",
          query: { "limit" => limit, "cursor" => cursor, "phone" => phone, "email" => email, "document_number" => document_number, "external_id" => external_id, "updated_after" => updated_after, "query" => query }
        )
      end

      # Retrieve a customer.
      #
      # @param id [String]
      # @return [Hash] {Types::Customer}
      # @raise [Wonkka::Error] when the API refuses the request
      def retrieve(id)
        @transport.request("GET", "/customers/#{Transport.escape(id)}")
      end

      # Create or update a customer.
      #
      # @param id [String]
      # @param body [Hash] {Types::CustomerWrite}
      # @param location_id [String, nil]
      # @return [Hash] {Types::Customer}
      # @raise [Wonkka::Error] when the API refuses the request
      def sync(id, body, location_id: nil)
        @transport.request(
          "PUT",
          "/customers/#{Transport.escape(id)}",
          query: { "location_id" => location_id },
          body: body
        )
      end

      # Retrieve a customer's insights.
      #
      # @param id [String]
      # @param location_id [String, nil]
      # @return [Hash] {Types::CustomerInsights}
      # @raise [Wonkka::Error] when the API refuses the request
      def retrieve_insights(id, location_id: nil)
        @transport.request(
          "GET",
          "/customers/#{Transport.escape(id)}/insights",
          query: { "location_id" => location_id }
        )
      end

      # Retrieve a customer's notes.
      #
      # @param id [String]
      # @return [Hash] {Types::CustomerNotes}
      # @raise [Wonkka::Error] when the API refuses the request
      def retrieve_notes(id)
        @transport.request("GET", "/customers/#{Transport.escape(id)}/notes")
      end

      # Replace a customer's notes.
      #
      # @param id [String]
      # @param body [Hash] {Types::CustomerNotesWrite}
      # @return [Hash] {Types::CustomerNotes}
      # @raise [Wonkka::Error] when the API refuses the request
      def update_notes(id, body)
        @transport.request(
          "PUT",
          "/customers/#{Transport.escape(id)}/notes",
          body: body
        )
      end
    end

    class Records
      # @api private
      def initialize(transport)
        @transport = transport
      end

      # List record types.
      #
      # @param limit [Integer, nil]
      # @param cursor [String, nil]
      # @param location_id [String, nil]
      # @return [Hash] {Types::RecordTypeList}
      # @raise [Wonkka::Error] when the API refuses the request
      def list_types(limit: nil, cursor: nil, location_id: nil)
        @transport.request(
          "GET",
          "/record-types",
          query: { "limit" => limit, "cursor" => cursor, "location_id" => location_id }
        )
      end

      # Retrieve how a customer stands with their records.
      #
      # @param id [String]
      # @param location_id [String, nil]
      # @param attendee_name [String, nil]
      # @return [Hash] {Types::CustomerRecordStanding}
      # @raise [Wonkka::Error] when the API refuses the request
      def retrieve_customer_standing(id, location_id: nil, attendee_name: nil)
        @transport.request(
          "GET",
          "/customers/#{Transport.escape(id)}/record-standing",
          query: { "location_id" => location_id, "attendee_name" => attendee_name }
        )
      end

      # List a customer's records.
      #
      # @param id [String]
      # @param limit [Integer, nil]
      # @param cursor [String, nil]
      # @param location_id [String, nil]
      # @param record_type_id [String, nil]
      # @return [Hash] {Types::CustomerRecordList}
      # @raise [Wonkka::Error] when the API refuses the request
      def list_customer(id, limit: nil, cursor: nil, location_id: nil, record_type_id: nil)
        @transport.request(
          "GET",
          "/customers/#{Transport.escape(id)}/records",
          query: { "limit" => limit, "cursor" => cursor, "location_id" => location_id, "record_type_id" => record_type_id }
        )
      end

      # Ask a customer for a record.
      #
      # @param body [Hash] {Types::RecordRequestCreate}
      # @param location_id [String, nil]
      # @return [Hash] {Types::RecordRequest}
      # @raise [Wonkka::Error] when the API refuses the request
      def create_request(body, location_id: nil)
        @transport.request(
          "POST",
          "/record-requests",
          query: { "location_id" => location_id },
          body: body
        )
      end

      # Cancel a record request.
      #
      # @param id [String]
      # @param body [Hash] {Types::CancelRecordRequestBody}
      # @return [Hash] {Types::RecordRequest}
      # @raise [Wonkka::Error] when the API refuses the request
      def cancel_request(id, body)
        @transport.request(
          "POST",
          "/record-requests/#{Transport.escape(id)}/cancel",
          body: body
        )
      end
    end

    class Conversations
      # @api private
      def initialize(transport)
        @transport = transport
      end

      # List conversations.
      #
      # @param limit [Integer, nil]
      # @param cursor [String, nil]
      # @param location_id [String, nil]
      # @param state [String, nil] `"open"` | `"resolved"`
      # @param needs_attention [Boolean, nil]
      # @param unread [Boolean, nil]
      # @param customer_id [String, nil]
      # @param phone [String, nil]
      # @param label_id [String, nil]
      # @param query [String, nil]
      # @return [Hash] {Types::ConversationList}
      # @raise [Wonkka::Error] when the API refuses the request
      def list(limit: nil, cursor: nil, location_id: nil, state: nil, needs_attention: nil, unread: nil, customer_id: nil, phone: nil, label_id: nil, query: nil)
        @transport.request(
          "GET",
          "/conversations",
          query: { "limit" => limit, "cursor" => cursor, "location_id" => location_id, "state" => state, "needs_attention" => needs_attention, "unread" => unread, "customer_id" => customer_id, "phone" => phone, "label_id" => label_id, "query" => query }
        )
      end

      # Retrieve a conversation.
      #
      # @param id [String]
      # @return [Hash] {Types::Conversation}
      # @raise [Wonkka::Error] when the API refuses the request
      def retrieve(id)
        @transport.request("GET", "/conversations/#{Transport.escape(id)}")
      end

      # List a conversation's messages.
      #
      # @param id [String]
      # @param limit [Integer, nil]
      # @param cursor [String, nil]
      # @return [Hash] {Types::MessageList}
      # @raise [Wonkka::Error] when the API refuses the request
      def list_messages(id, limit: nil, cursor: nil)
        @transport.request(
          "GET",
          "/conversations/#{Transport.escape(id)}/messages",
          query: { "limit" => limit, "cursor" => cursor }
        )
      end

      # Send a message.
      #
      # @param id [String]
      # @param body [Hash] {Types::MessageSend}
      # @return [Hash] {Types::Message}
      # @raise [Wonkka::Error] when the API refuses the request
      def send_message(id, body)
        @transport.request(
          "POST",
          "/conversations/#{Transport.escape(id)}/messages",
          body: body
        )
      end

      # Take a conversation.
      #
      # @param id [String]
      # @param body [Hash] {Types::HoldConversationBody}
      # @return [Hash] {Types::Conversation}
      # @raise [Wonkka::Error] when the API refuses the request
      def hold(id, body)
        @transport.request(
          "POST",
          "/conversations/#{Transport.escape(id)}/hold",
          body: body
        )
      end

      # Give a conversation back.
      #
      # @param id [String]
      # @param body [Hash] {Types::ReleaseConversationBody}
      # @return [Hash] {Types::Conversation}
      # @raise [Wonkka::Error] when the API refuses the request
      def release(id, body)
        @transport.request(
          "POST",
          "/conversations/#{Transport.escape(id)}/release",
          body: body
        )
      end

      # Resolve a conversation.
      #
      # @param id [String]
      # @param body [Hash] {Types::ResolveConversationBody}
      # @return [Hash] {Types::Conversation}
      # @raise [Wonkka::Error] when the API refuses the request
      def resolve(id, body)
        @transport.request(
          "POST",
          "/conversations/#{Transport.escape(id)}/resolve",
          body: body
        )
      end
    end

    class Surveys
      # @api private
      def initialize(transport)
        @transport = transport
      end

      # List survey responses.
      #
      # @param limit [Integer, nil]
      # @param cursor [String, nil]
      # @param location_id [String, nil]
      # @param kind [String, nil] `"service"` | `"agent"`
      # @param rating [String, nil] `"great"` | `"good"` | `"poor"` | `"helpful"` | `"unhelpful"`
      # @param customer_id [String, nil]
      # @param responded_after [String, nil]
      # @return [Hash] {Types::SurveyResponseList}
      # @raise [Wonkka::Error] when the API refuses the request
      def list_responses(limit: nil, cursor: nil, location_id: nil, kind: nil, rating: nil, customer_id: nil, responded_after: nil)
        @transport.request(
          "GET",
          "/survey-responses",
          query: { "limit" => limit, "cursor" => cursor, "location_id" => location_id, "kind" => kind, "rating" => rating, "customer_id" => customer_id, "responded_after" => responded_after }
        )
      end
    end

    class Assistant
      # @api private
      def initialize(transport)
        @transport = transport
      end

      # Retrieve the assistant's knowledge.
      #
      # @param location_id [String, nil]
      # @return [Hash] {Types::AssistantKnowledge}
      # @raise [Wonkka::Error] when the API refuses the request
      def retrieve_knowledge(location_id: nil)
        @transport.request(
          "GET",
          "/assistant/knowledge",
          query: { "location_id" => location_id }
        )
      end

      # Update the assistant's knowledge.
      #
      # @param body [Hash] {Types::AssistantKnowledgeWrite}
      # @param location_id [String, nil]
      # @return [Hash] {Types::AssistantKnowledge}
      # @raise [Wonkka::Error] when the API refuses the request
      def update_knowledge(body, location_id: nil)
        @transport.request(
          "PUT",
          "/assistant/knowledge",
          query: { "location_id" => location_id },
          body: body
        )
      end
    end

    class Orders
      # @api private
      def initialize(transport)
        @transport = transport
      end

      # List orders.
      #
      # @param limit [Integer, nil]
      # @param cursor [String, nil]
      # @param location_id [String, nil]
      # @param status [String, nil] `"pending_payment"` | `"confirmed"` | `"completed"` | `"canceled"` | `"expired"`
      # @param created_after [String, nil]
      # @param created_before [String, nil]
      # @param updated_after [String, nil]
      # @param customer_id [String, nil]
      # @param external_id [String, nil]
      # @return [Hash] {Types::OrderList}
      # @raise [Wonkka::Error] when the API refuses the request
      def list(limit: nil, cursor: nil, location_id: nil, status: nil, created_after: nil, created_before: nil, updated_after: nil, customer_id: nil, external_id: nil)
        @transport.request(
          "GET",
          "/orders",
          query: { "limit" => limit, "cursor" => cursor, "location_id" => location_id, "status" => status, "created_after" => created_after, "created_before" => created_before, "updated_after" => updated_after, "customer_id" => customer_id, "external_id" => external_id }
        )
      end

      # Retrieve an order.
      #
      # @param id [String]
      # @return [Hash] {Types::Order}
      # @raise [Wonkka::Error] when the API refuses the request
      def retrieve(id)
        @transport.request("GET", "/orders/#{Transport.escape(id)}")
      end

      # Create an order.
      #
      # @param body [Hash] {Types::OrderCreate}
      # @param location_id [String, nil]
      # @return [Hash] {Types::Order}
      # @raise [Wonkka::Error] when the API refuses the request
      def create(body, location_id: nil)
        @transport.request(
          "POST",
          "/orders",
          query: { "location_id" => location_id },
          body: body
        )
      end

      # Retrieve delivery options.
      #
      # @param location_id [String, nil]
      # @param date [String, nil]
      # @param zone_id [String, nil]
      # @return [Hash] {Types::DeliveryOptions}
      # @raise [Wonkka::Error] when the API refuses the request
      def retrieve_delivery_options(location_id: nil, date: nil, zone_id: nil)
        @transport.request(
          "GET",
          "/delivery-options",
          query: { "location_id" => location_id, "date" => date, "zone_id" => zone_id }
        )
      end

      # Move an order forward.
      #
      # @param id [String]
      # @param body [Hash] {Types::OrderProgress}
      # @return [Hash] {Types::Order}
      # @raise [Wonkka::Error] when the API refuses the request
      def progress(id, body)
        @transport.request(
          "POST",
          "/orders/#{Transport.escape(id)}/progress",
          body: body
        )
      end

      # Cancel an order.
      #
      # @param id [String]
      # @param body [Hash] {Types::OrderCancel}
      # @return [Hash] {Types::Order}
      # @raise [Wonkka::Error] when the API refuses the request
      def cancel(id, body)
        @transport.request(
          "POST",
          "/orders/#{Transport.escape(id)}/cancel",
          body: body
        )
      end

      # Change an order.
      #
      # @param id [String]
      # @param body [Hash] {Types::OrderUpdate}
      # @return [Hash] {Types::OrderChange}
      # @raise [Wonkka::Error] when the API refuses the request
      def update(id, body)
        @transport.request(
          "PUT",
          "/orders/#{Transport.escape(id)}",
          body: body
        )
      end

      # Record a payment collected elsewhere.
      #
      # @param id [String]
      # @param body [Hash] {Types::OrderPayment}
      # @return [Hash] {Types::Order}
      # @raise [Wonkka::Error] when the API refuses the request
      def record_payment(id, body)
        @transport.request(
          "POST",
          "/orders/#{Transport.escape(id)}/payments",
          body: body
        )
      end

      # Quote an order.
      #
      # @param body [Hash] {Types::OrderCreate}
      # @param location_id [String, nil]
      # @return [Hash] {Types::OrderQuote}
      # @raise [Wonkka::Error] when the API refuses the request
      def quote(body, location_id: nil)
        @transport.request(
          "POST",
          "/orders/quote",
          query: { "location_id" => location_id },
          body: body
        )
      end

      # Retrieve order settings.
      #
      # @param location_id [String, nil]
      # @return [Hash] {Types::OrderSettings}
      # @raise [Wonkka::Error] when the API refuses the request
      def retrieve_settings(location_id: nil)
        @transport.request(
          "GET",
          "/order-settings",
          query: { "location_id" => location_id }
        )
      end

      # Reschedule an order.
      #
      # @param id [String]
      # @param body [Hash] {Types::OrderReschedule}
      # @return [Hash] {Types::Order}
      # @raise [Wonkka::Error] when the API refuses the request
      def reschedule(id, body)
        @transport.request(
          "POST",
          "/orders/#{Transport.escape(id)}/reschedule",
          body: body
        )
      end

      # Announce a delay.
      #
      # @param id [String]
      # @param body [Hash] {Types::OrderDelay}
      # @return [Hash] {Types::Order}
      # @raise [Wonkka::Error] when the API refuses the request
      def delay(id, body)
        @transport.request(
          "POST",
          "/orders/#{Transport.escape(id)}/delay",
          body: body
        )
      end

      # List quotes.
      #
      # @param limit [Integer, nil]
      # @param cursor [String, nil]
      # @param location_id [String, nil]
      # @param customer_id [String, nil]
      # @param created_after [String, nil]
      # @return [Hash] {Types::QuoteList}
      # @raise [Wonkka::Error] when the API refuses the request
      def list_quotes(limit: nil, cursor: nil, location_id: nil, customer_id: nil, created_after: nil)
        @transport.request(
          "GET",
          "/quotes",
          query: { "limit" => limit, "cursor" => cursor, "location_id" => location_id, "customer_id" => customer_id, "created_after" => created_after }
        )
      end

      # Retrieve a quote.
      #
      # @param id [String]
      # @return [Hash] {Types::Quote}
      # @raise [Wonkka::Error] when the API refuses the request
      def retrieve_quote(id)
        @transport.request("GET", "/quotes/#{Transport.escape(id)}")
      end
    end

    class Bookings
      # @api private
      def initialize(transport)
        @transport = transport
      end

      # List bookings.
      #
      # @param limit [Integer, nil]
      # @param cursor [String, nil]
      # @param location_id [String, nil]
      # @param status [String, nil] `"pending_payment"` | `"confirmed"` | `"completed"` | `"canceled"` | `"expired"`
      # @param starts_after [String, nil]
      # @param starts_before [String, nil]
      # @param updated_after [String, nil]
      # @param customer_id [String, nil]
      # @param professional_id [String, nil]
      # @param service_id [String, nil]
      # @param sort [String, nil] `"created_at"` | `"starts_at"`
      # @return [Hash] {Types::BookingList}
      # @raise [Wonkka::Error] when the API refuses the request
      def list(limit: nil, cursor: nil, location_id: nil, status: nil, starts_after: nil, starts_before: nil, updated_after: nil, customer_id: nil, professional_id: nil, service_id: nil, sort: nil)
        @transport.request(
          "GET",
          "/bookings",
          query: { "limit" => limit, "cursor" => cursor, "location_id" => location_id, "status" => status, "starts_after" => starts_after, "starts_before" => starts_before, "updated_after" => updated_after, "customer_id" => customer_id, "professional_id" => professional_id, "service_id" => service_id, "sort" => sort }
        )
      end

      # Retrieve a booking.
      #
      # @param id [String]
      # @return [Hash] {Types::Booking}
      # @raise [Wonkka::Error] when the API refuses the request
      def retrieve(id)
        @transport.request("GET", "/bookings/#{Transport.escape(id)}")
      end

      # Create a booking.
      #
      # @param body [Hash] {Types::BookingCreate}
      # @param location_id [String, nil]
      # @return [Hash] {Types::Booking}
      # @raise [Wonkka::Error] when the API refuses the request
      def create(body, location_id: nil)
        @transport.request(
          "POST",
          "/bookings",
          query: { "location_id" => location_id },
          body: body
        )
      end

      # Cancel a booking.
      #
      # @param id [String]
      # @param body [Hash] {Types::BookingCancel}
      # @return [Hash] {Types::Booking}
      # @raise [Wonkka::Error] when the API refuses the request
      def cancel(id, body)
        @transport.request(
          "POST",
          "/bookings/#{Transport.escape(id)}/cancel",
          body: body
        )
      end

      # Create several bookings.
      #
      # @param body [Hash] {Types::BookingGroupCreate}
      # @param location_id [String, nil]
      # @return [Hash] {Types::BookingGroup}
      # @raise [Wonkka::Error] when the API refuses the request
      def create_group(body, location_id: nil)
        @transport.request(
          "POST",
          "/booking-groups",
          query: { "location_id" => location_id },
          body: body
        )
      end

      # Preview repeating a booking.
      #
      # @param id [String]
      # @param body [Hash] {Types::BookingRepeatPreviewCreate}
      # @return [Hash] {Types::BookingRepeatPreview}
      # @raise [Wonkka::Error] when the API refuses the request
      def preview_repeat(id, body)
        @transport.request(
          "POST",
          "/bookings/#{Transport.escape(id)}/repeat/preview",
          body: body
        )
      end

      # Repeat a booking.
      #
      # @param id [String]
      # @param body [Hash] {Types::BookingRepeatCreate}
      # @return [Hash] {Types::BookingRepeat}
      # @raise [Wonkka::Error] when the API refuses the request
      def repeat(id, body)
        @transport.request(
          "POST",
          "/bookings/#{Transport.escape(id)}/repeat",
          body: body
        )
      end

      # Reschedule a booking.
      #
      # @param id [String]
      # @param body [Hash] {Types::BookingReschedule}
      # @return [Hash] {Types::Booking}
      # @raise [Wonkka::Error] when the API refuses the request
      def reschedule(id, body)
        @transport.request(
          "POST",
          "/bookings/#{Transport.escape(id)}/reschedule",
          body: body
        )
      end

      # Retrieve how long a rental can be kept.
      #
      # @param id [String]
      # @return [Hash] {Types::RentalExtension}
      # @raise [Wonkka::Error] when the API refuses the request
      def retrieve_rental_extension(id)
        @transport.request("GET", "/bookings/#{Transport.escape(id)}/extension")
      end

      # Extend a rental.
      #
      # @param id [String]
      # @param body [Hash] {Types::RentalExtend}
      # @return [Hash] {Types::Booking}
      # @raise [Wonkka::Error] when the API refuses the request
      def extend_rental(id, body)
        @transport.request(
          "POST",
          "/bookings/#{Transport.escape(id)}/extend",
          body: body
        )
      end

      # Mark a booking's attendance.
      #
      # @param id [String]
      # @param body [Hash] {Types::BookingAttendance}
      # @return [Hash] {Types::Booking}
      # @raise [Wonkka::Error] when the API refuses the request
      def mark_attendance(id, body)
        @transport.request(
          "POST",
          "/bookings/#{Transport.escape(id)}/attendance",
          body: body
        )
      end

      # Retrieve the booking rules.
      #
      # @param location_id [String, nil]
      # @return [Hash] {Types::BookingSettings}
      # @raise [Wonkka::Error] when the API refuses the request
      def retrieve_settings(location_id: nil)
        @transport.request(
          "GET",
          "/booking-settings",
          query: { "location_id" => location_id }
        )
      end

      # List blocks.
      #
      # @param limit [Integer, nil]
      # @param cursor [String, nil]
      # @param location_id [String, nil]
      # @param ends_after [String, nil]
      # @param starts_before [String, nil]
      # @param professional_id [String, nil]
      # @param resource_id [String, nil]
      # @return [Hash] {Types::BlockList}
      # @raise [Wonkka::Error] when the API refuses the request
      def list_blocks(limit: nil, cursor: nil, location_id: nil, ends_after: nil, starts_before: nil, professional_id: nil, resource_id: nil)
        @transport.request(
          "GET",
          "/blocks",
          query: { "limit" => limit, "cursor" => cursor, "location_id" => location_id, "ends_after" => ends_after, "starts_before" => starts_before, "professional_id" => professional_id, "resource_id" => resource_id }
        )
      end

      # Create a block.
      #
      # @param body [Hash] {Types::BlockCreate}
      # @param location_id [String, nil]
      # @return [Hash] {Types::Block}
      # @raise [Wonkka::Error] when the API refuses the request
      def create_block(body, location_id: nil)
        @transport.request(
          "POST",
          "/blocks",
          query: { "location_id" => location_id },
          body: body
        )
      end

      # Delete a block.
      #
      # @param id [String]
      # @param body [Hash] {Types::DeleteBlockBody}
      # @return [Hash] {Types::BlockDeleted}
      # @raise [Wonkka::Error] when the API refuses the request
      def delete_block(id, body)
        @transport.request(
          "POST",
          "/blocks/#{Transport.escape(id)}/delete",
          body: body
        )
      end

      # List hours changes.
      #
      # @param limit [Integer, nil]
      # @param cursor [String, nil]
      # @param location_id [String, nil]
      # @param professional_id [String, nil]
      # @return [Hash] {Types::HoursChangeList}
      # @raise [Wonkka::Error] when the API refuses the request
      def list_hours_changes(limit: nil, cursor: nil, location_id: nil, professional_id: nil)
        @transport.request(
          "GET",
          "/hours-changes",
          query: { "limit" => limit, "cursor" => cursor, "location_id" => location_id, "professional_id" => professional_id }
        )
      end

      # Create an hours change.
      #
      # @param body [Hash] {Types::HoursChangeCreate}
      # @param location_id [String, nil]
      # @return [Hash] {Types::HoursChange}
      # @raise [Wonkka::Error] when the API refuses the request
      def create_hours_change(body, location_id: nil)
        @transport.request(
          "POST",
          "/hours-changes",
          query: { "location_id" => location_id },
          body: body
        )
      end

      # Delete an hours change.
      #
      # @param id [String]
      # @param body [Hash] {Types::DeleteHoursChangeBody}
      # @return [Hash] {Types::HoursChangeDeleted}
      # @raise [Wonkka::Error] when the API refuses the request
      def delete_hours_change(id, body)
        @transport.request(
          "POST",
          "/hours-changes/#{Transport.escape(id)}/delete",
          body: body
        )
      end

      # List services.
      #
      # @param limit [Integer, nil]
      # @param cursor [String, nil]
      # @param location_id [String, nil]
      # @return [Hash] {Types::ServiceList}
      # @raise [Wonkka::Error] when the API refuses the request
      def list_services(limit: nil, cursor: nil, location_id: nil)
        @transport.request(
          "GET",
          "/services",
          query: { "limit" => limit, "cursor" => cursor, "location_id" => location_id }
        )
      end

      # Retrieve a service.
      #
      # @param id [String]
      # @return [Hash] {Types::Service}
      # @raise [Wonkka::Error] when the API refuses the request
      def retrieve_service(id)
        @transport.request("GET", "/services/#{Transport.escape(id)}")
      end

      # Sync services.
      #
      # @param body [Hash] {Types::ServiceSyncRequest}
      # @param location_id [String, nil]
      # @return [Hash] {Types::ServiceSync}
      # @raise [Wonkka::Error] when the API refuses the request
      def sync_services(body, location_id: nil)
        @transport.request(
          "POST",
          "/services/batch",
          query: { "location_id" => location_id },
          body: body
        )
      end

      # Retrieve a service's free times.
      #
      # @param id [String]
      # @param date [String, nil]
      # @param date_from [String, nil]
      # @param date_to [String, nil]
      # @param professional_id [String, nil]
      # @param stay_units [Integer, nil]
      # @param stay_unit [String, nil] `"day"` | `"night"` | `"week"` | `"half_month"` | `"month"`
      # @return [Hash] {Types::Availability}
      # @raise [Wonkka::Error] when the API refuses the request
      def retrieve_service_availability(id, date: nil, date_from: nil, date_to: nil, professional_id: nil, stay_units: nil, stay_unit: nil)
        @transport.request(
          "GET",
          "/services/#{Transport.escape(id)}/availability",
          query: { "date" => date, "date_from" => date_from, "date_to" => date_to, "professional_id" => professional_id, "stay_units" => stay_units, "stay_unit" => stay_unit }
        )
      end

      # List professionals.
      #
      # @param limit [Integer, nil]
      # @param cursor [String, nil]
      # @param location_id [String, nil]
      # @return [Hash] {Types::ProfessionalList}
      # @raise [Wonkka::Error] when the API refuses the request
      def list_professionals(limit: nil, cursor: nil, location_id: nil)
        @transport.request(
          "GET",
          "/professionals",
          query: { "limit" => limit, "cursor" => cursor, "location_id" => location_id }
        )
      end

      # Retrieve a professional.
      #
      # @param id [String]
      # @return [Hash] {Types::Professional}
      # @raise [Wonkka::Error] when the API refuses the request
      def retrieve_professional(id)
        @transport.request("GET", "/professionals/#{Transport.escape(id)}")
      end

      # Record a booking's payment collected elsewhere.
      #
      # @param id [String]
      # @param body [Hash] {Types::BookingPayment}
      # @return [Hash] {Types::Booking}
      # @raise [Wonkka::Error] when the API refuses the request
      def record_payment(id, body)
        @transport.request(
          "POST",
          "/bookings/#{Transport.escape(id)}/payments",
          body: body
        )
      end
    end

    class Classes
      # @api private
      def initialize(transport)
        @transport = transport
      end

      # List classes.
      #
      # @param limit [Integer, nil]
      # @param cursor [String, nil]
      # @param location_id [String, nil]
      # @param status [String, nil] `"scheduled"` | `"canceled"`
      # @param starts_after [String, nil]
      # @param starts_before [String, nil]
      # @return [Hash] {Types::ClassList}
      # @raise [Wonkka::Error] when the API refuses the request
      def list(limit: nil, cursor: nil, location_id: nil, status: nil, starts_after: nil, starts_before: nil)
        @transport.request(
          "GET",
          "/classes",
          query: { "limit" => limit, "cursor" => cursor, "location_id" => location_id, "status" => status, "starts_after" => starts_after, "starts_before" => starts_before }
        )
      end

      # Retrieve a class.
      #
      # @param id [String]
      # @return [Hash] {Types::ClassSession}
      # @raise [Wonkka::Error] when the API refuses the request
      def retrieve(id)
        @transport.request("GET", "/classes/#{Transport.escape(id)}")
      end

      # Cancel a class.
      #
      # @param id [String]
      # @param body [Hash] {Types::ClassCancel}
      # @return [Hash] {Types::ClassSession}
      # @raise [Wonkka::Error] when the API refuses the request
      def cancel(id, body)
        @transport.request(
          "POST",
          "/classes/#{Transport.escape(id)}/cancel",
          body: body
        )
      end

      # List class services.
      #
      # @param limit [Integer, nil]
      # @param cursor [String, nil]
      # @param location_id [String, nil]
      # @return [Hash] {Types::ClassServiceList}
      # @raise [Wonkka::Error] when the API refuses the request
      def list_services(limit: nil, cursor: nil, location_id: nil)
        @transport.request(
          "GET",
          "/class-services",
          query: { "limit" => limit, "cursor" => cursor, "location_id" => location_id }
        )
      end

      # List class schedules.
      #
      # @param limit [Integer, nil]
      # @param cursor [String, nil]
      # @param location_id [String, nil]
      # @param service_id [String, nil]
      # @return [Hash] {Types::ClassScheduleList}
      # @raise [Wonkka::Error] when the API refuses the request
      def list_schedules(limit: nil, cursor: nil, location_id: nil, service_id: nil)
        @transport.request(
          "GET",
          "/class-schedules",
          query: { "limit" => limit, "cursor" => cursor, "location_id" => location_id, "service_id" => service_id }
        )
      end
    end

    class Enrollments
      # @api private
      def initialize(transport)
        @transport = transport
      end

      # List enrollments.
      #
      # @param limit [Integer, nil]
      # @param cursor [String, nil]
      # @param location_id [String, nil]
      # @param class_session_id [String, nil]
      # @param status [String, nil] `"enrolled"` | `"waitlisted"` | `"canceled"`
      # @param customer_id [String, nil]
      # @param starts_after [String, nil]
      # @param starts_before [String, nil]
      # @return [Hash] {Types::EnrollmentList}
      # @raise [Wonkka::Error] when the API refuses the request
      def list(limit: nil, cursor: nil, location_id: nil, class_session_id: nil, status: nil, customer_id: nil, starts_after: nil, starts_before: nil)
        @transport.request(
          "GET",
          "/enrollments",
          query: { "limit" => limit, "cursor" => cursor, "location_id" => location_id, "class_session_id" => class_session_id, "status" => status, "customer_id" => customer_id, "starts_after" => starts_after, "starts_before" => starts_before }
        )
      end

      # Retrieve an enrollment.
      #
      # @param id [String]
      # @return [Hash] {Types::Enrollment}
      # @raise [Wonkka::Error] when the API refuses the request
      def retrieve(id)
        @transport.request("GET", "/enrollments/#{Transport.escape(id)}")
      end

      # Create an enrollment.
      #
      # @param body [Hash] {Types::EnrollmentCreate}
      # @return [Hash] {Types::Enrollment}
      # @raise [Wonkka::Error] when the API refuses the request
      def create(body)
        @transport.request(
          "POST",
          "/enrollments",
          body: body
        )
      end

      # Cancel an enrollment.
      #
      # @param id [String]
      # @param body [Hash] {Types::EnrollmentCancel}
      # @return [Hash] {Types::Enrollment}
      # @raise [Wonkka::Error] when the API refuses the request
      def cancel(id, body)
        @transport.request(
          "POST",
          "/enrollments/#{Transport.escape(id)}/cancel",
          body: body
        )
      end

      # Mark attendance.
      #
      # @param id [String]
      # @param body [Hash] {Types::EnrollmentAttendance}
      # @return [Hash] {Types::Enrollment}
      # @raise [Wonkka::Error] when the API refuses the request
      def mark_attendance(id, body)
        @transport.request(
          "POST",
          "/enrollments/#{Transport.escape(id)}/attendance",
          body: body
        )
      end

      # Move an enrollment.
      #
      # @param id [String]
      # @param body [Hash] {Types::EnrollmentMove}
      # @return [Hash] {Types::Enrollment}
      # @raise [Wonkka::Error] when the API refuses the request
      def move(id, body)
        @transport.request(
          "POST",
          "/enrollments/#{Transport.escape(id)}/move",
          body: body
        )
      end

      # Record an enrollment's payment collected elsewhere.
      #
      # @param id [String]
      # @param body [Hash] {Types::EnrollmentPayment}
      # @return [Hash] {Types::Enrollment}
      # @raise [Wonkka::Error] when the API refuses the request
      def record_payment(id, body)
        @transport.request(
          "POST",
          "/enrollments/#{Transport.escape(id)}/payments",
          body: body
        )
      end
    end

    class Memberships
      # @api private
      def initialize(transport)
        @transport = transport
      end

      # List membership plans.
      #
      # @param limit [Integer, nil]
      # @param cursor [String, nil]
      # @param location_id [String, nil]
      # @return [Hash] {Types::MembershipPlanList}
      # @raise [Wonkka::Error] when the API refuses the request
      def list_plans(limit: nil, cursor: nil, location_id: nil)
        @transport.request(
          "GET",
          "/membership-plans",
          query: { "limit" => limit, "cursor" => cursor, "location_id" => location_id }
        )
      end

      # List memberships.
      #
      # @param limit [Integer, nil]
      # @param cursor [String, nil]
      # @param location_id [String, nil]
      # @param status [String, nil] `"active"` | `"past_due"` | `"paused"` | `"canceled"` | `"expired"`
      # @param customer_id [String, nil]
      # @return [Hash] {Types::MembershipList}
      # @raise [Wonkka::Error] when the API refuses the request
      def list(limit: nil, cursor: nil, location_id: nil, status: nil, customer_id: nil)
        @transport.request(
          "GET",
          "/memberships",
          query: { "limit" => limit, "cursor" => cursor, "location_id" => location_id, "status" => status, "customer_id" => customer_id }
        )
      end

      # Retrieve a membership.
      #
      # @param id [String]
      # @return [Hash] {Types::Membership}
      # @raise [Wonkka::Error] when the API refuses the request
      def retrieve(id)
        @transport.request("GET", "/memberships/#{Transport.escape(id)}")
      end

      # Create a membership.
      #
      # @param body [Hash] {Types::MembershipCreate}
      # @param location_id [String, nil]
      # @return [Hash] {Types::Membership}
      # @raise [Wonkka::Error] when the API refuses the request
      def create(body, location_id: nil)
        @transport.request(
          "POST",
          "/memberships",
          query: { "location_id" => location_id },
          body: body
        )
      end

      # Cancel a membership.
      #
      # @param id [String]
      # @param body [Hash] {Types::MembershipCancel}
      # @return [Hash] {Types::Membership}
      # @raise [Wonkka::Error] when the API refuses the request
      def cancel(id, body)
        @transport.request(
          "POST",
          "/memberships/#{Transport.escape(id)}/cancel",
          body: body
        )
      end

      # Pause a membership.
      #
      # @param id [String]
      # @param body [Hash] {Types::MembershipPause}
      # @return [Hash] {Types::Membership}
      # @raise [Wonkka::Error] when the API refuses the request
      def pause(id, body)
        @transport.request(
          "POST",
          "/memberships/#{Transport.escape(id)}/pause",
          body: body
        )
      end

      # Resume a membership.
      #
      # @param id [String]
      # @param body [Hash] {Types::ResumeMembershipBody}
      # @return [Hash] {Types::Membership}
      # @raise [Wonkka::Error] when the API refuses the request
      def resume(id, body)
        @transport.request(
          "POST",
          "/memberships/#{Transport.escape(id)}/resume",
          body: body
        )
      end

      # Renew a membership.
      #
      # @param id [String]
      # @param body [Hash] {Types::MembershipRenew}
      # @return [Hash] {Types::Membership}
      # @raise [Wonkka::Error] when the API refuses the request
      def renew(id, body)
        @transport.request(
          "POST",
          "/memberships/#{Transport.escape(id)}/renew",
          body: body
        )
      end

      # Set a member's schedule.
      #
      # @param id [String]
      # @param body [Hash] {Types::MembershipSchedule}
      # @return [Hash] {Types::Membership}
      # @raise [Wonkka::Error] when the API refuses the request
      def set_schedule(id, body)
        @transport.request(
          "PUT",
          "/memberships/#{Transport.escape(id)}/schedule",
          body: body
        )
      end

      # Set the uses of a benefit.
      #
      # @param id [String]
      # @param body [Hash] {Types::MembershipBenefitAdjust}
      # @return [Hash] {Types::Membership}
      # @raise [Wonkka::Error] when the API refuses the request
      def adjust_benefit(id, body)
        @transport.request(
          "POST",
          "/memberships/#{Transport.escape(id)}/benefit-usage",
          body: body
        )
      end

      # List membership coupons.
      #
      # @param limit [Integer, nil]
      # @param cursor [String, nil]
      # @param location_id [String, nil]
      # @return [Hash] {Types::MembershipCouponList}
      # @raise [Wonkka::Error] when the API refuses the request
      def list_coupons(limit: nil, cursor: nil, location_id: nil)
        @transport.request(
          "GET",
          "/membership-coupons",
          query: { "limit" => limit, "cursor" => cursor, "location_id" => location_id }
        )
      end

      # Retrieve a member's coupon.
      #
      # @param id [String]
      # @return [Hash] {Types::MembershipCouponState}
      # @raise [Wonkka::Error] when the API refuses the request
      def retrieve_coupon(id)
        @transport.request("GET", "/memberships/#{Transport.escape(id)}/coupon")
      end

      # Preview a member's coupon.
      #
      # @param id [String]
      # @param body [Hash] {Types::MembershipCouponPreviewRequest}
      # @return [Hash] {Types::MembershipCouponPreview}
      # @raise [Wonkka::Error] when the API refuses the request
      def preview_coupon(id, body)
        @transport.request(
          "POST",
          "/memberships/#{Transport.escape(id)}/coupon/preview",
          body: body
        )
      end

      # Set a member's coupon.
      #
      # @param id [String]
      # @param body [Hash] {Types::MembershipCouponSet}
      # @return [Hash] {Types::MembershipCouponState}
      # @raise [Wonkka::Error] when the API refuses the request
      def set_coupon(id, body)
        @transport.request(
          "PUT",
          "/memberships/#{Transport.escape(id)}/coupon",
          body: body
        )
      end
    end

    class Access
      # @api private
      def initialize(transport)
        @transport = transport
      end

      # Check access.
      #
      # @param body [Hash] {Types::AccessCheckCreate}
      # @param location_id [String, nil]
      # @return [Hash] {Types::AccessCheck}
      # @raise [Wonkka::Error] when the API refuses the request
      def check(body, location_id: nil)
        @transport.request(
          "POST",
          "/access-checks",
          query: { "location_id" => location_id },
          body: body
        )
      end

      # Create a check-in.
      #
      # @param body [Hash] {Types::CheckInCreate}
      # @return [Hash] {Types::CheckIn}
      # @raise [Wonkka::Error] when the API refuses the request
      def create_check_in(body)
        @transport.request(
          "POST",
          "/check-ins",
          body: body
        )
      end

      # List check-ins.
      #
      # @param limit [Integer, nil]
      # @param cursor [String, nil]
      # @param location_id [String, nil]
      # @param customer_id [String, nil]
      # @param checked_in_after [String, nil]
      # @param checked_in_before [String, nil]
      # @return [Hash] {Types::CheckInList}
      # @raise [Wonkka::Error] when the API refuses the request
      def list_check_ins(limit: nil, cursor: nil, location_id: nil, customer_id: nil, checked_in_after: nil, checked_in_before: nil)
        @transport.request(
          "GET",
          "/check-ins",
          query: { "limit" => limit, "cursor" => cursor, "location_id" => location_id, "customer_id" => customer_id, "checked_in_after" => checked_in_after, "checked_in_before" => checked_in_before }
        )
      end
    end

    class Payments
      # @api private
      def initialize(transport)
        @transport = transport
      end

      # List payments.
      #
      # @param limit [Integer, nil]
      # @param cursor [String, nil]
      # @param location_id [String, nil]
      # @param status [String, nil] `"pending"` | `"pending_review"` | `"paid"` | `"refund_processing"` | `"refunded"` | `"disputed"` | `"failed"` | `"canceled"` | `"expired"`
      # @param method [String, nil] `"cash"` | `"bank_transfer"` | `"card"` | `"other"`
      # @param paid_after [String, nil]
      # @param paid_before [String, nil]
      # @param order_id [String, nil]
      # @param booking_id [String, nil]
      # @param enrollment_id [String, nil]
      # @param membership_id [String, nil]
      # @param work_order_id [String, nil]
      # @param table_reservation_id [String, nil]
      # @param customer_id [String, nil]
      # @return [Hash] {Types::PaymentList}
      # @raise [Wonkka::Error] when the API refuses the request
      def list(limit: nil, cursor: nil, location_id: nil, status: nil, method: nil, paid_after: nil, paid_before: nil, order_id: nil, booking_id: nil, enrollment_id: nil, membership_id: nil, work_order_id: nil, table_reservation_id: nil, customer_id: nil)
        @transport.request(
          "GET",
          "/payments",
          query: { "limit" => limit, "cursor" => cursor, "location_id" => location_id, "status" => status, "method" => method, "paid_after" => paid_after, "paid_before" => paid_before, "order_id" => order_id, "booking_id" => booking_id, "enrollment_id" => enrollment_id, "membership_id" => membership_id, "work_order_id" => work_order_id, "table_reservation_id" => table_reservation_id, "customer_id" => customer_id }
        )
      end

      # Retrieve a payment.
      #
      # @param id [String]
      # @return [Hash] {Types::Payment}
      # @raise [Wonkka::Error] when the API refuses the request
      def retrieve(id)
        @transport.request("GET", "/payments/#{Transport.escape(id)}")
      end

      # Ask a customer to pay.
      #
      # @param body [Hash] {Types::PaymentRequest}
      # @return [Hash] {Types::Payment}
      # @raise [Wonkka::Error] when the API refuses the request
      def create_request(body)
        @transport.request(
          "POST",
          "/payment-requests",
          body: body
        )
      end

      # Annul a recorded payment.
      #
      # @param id [String]
      # @param body [Hash] {Types::PaymentVoid}
      # @return [Hash] {Types::Payment}
      # @raise [Wonkka::Error] when the API refuses the request
      def void(id, body)
        @transport.request(
          "POST",
          "/payments/#{Transport.escape(id)}/void",
          body: body
        )
      end

      # Confirm a transfer.
      #
      # @param id [String]
      # @param body [Hash] {Types::PaymentConfirm}
      # @return [Hash] {Types::Payment}
      # @raise [Wonkka::Error] when the API refuses the request
      def confirm(id, body)
        @transport.request(
          "POST",
          "/payments/#{Transport.escape(id)}/confirm",
          body: body
        )
      end

      # Reject a reported transfer.
      #
      # @param id [String]
      # @param body [Hash] {Types::PaymentReject}
      # @return [Hash] {Types::Payment}
      # @raise [Wonkka::Error] when the API refuses the request
      def reject(id, body)
        @transport.request(
          "POST",
          "/payments/#{Transport.escape(id)}/reject",
          body: body
        )
      end

      # Close a payment link.
      #
      # @param id [String]
      # @param body [Hash] {Types::CancelPaymentRequestBody}
      # @return [Hash] {Types::Payment}
      # @raise [Wonkka::Error] when the API refuses the request
      def cancel_request(id, body)
        @transport.request(
          "POST",
          "/payment-requests/#{Transport.escape(id)}/cancel",
          body: body
        )
      end

      # Charge while the buyer waits.
      #
      # @param body [Hash] {Types::LiveChargeCreate}
      # @return [Hash] {Types::LiveCharge}
      # @raise [Wonkka::Error] when the API refuses the request
      def start_live_charge(body)
        @transport.request(
          "POST",
          "/live-charges",
          body: body
        )
      end

      # Retrieve a live charge.
      #
      # @param id [String]
      # @return [Hash] {Types::LiveCharge}
      # @raise [Wonkka::Error] when the API refuses the request
      def retrieve_live_charge(id)
        @transport.request("GET", "/live-charges/#{Transport.escape(id)}")
      end

      # Call off a live charge.
      #
      # @param id [String]
      # @param body [Hash] {Types::CancelLiveChargeBody}
      # @return [Hash] {Types::LiveCharge}
      # @raise [Wonkka::Error] when the API refuses the request
      def cancel_live_charge(id, body)
        @transport.request(
          "POST",
          "/live-charges/#{Transport.escape(id)}/cancel",
          body: body
        )
      end

      # Refund a payment.
      #
      # @param id [String]
      # @param body [Hash] {Types::RefundCreate}
      # @return [Hash] {Types::Refund}
      # @raise [Wonkka::Error] when the API refuses the request
      def refund(id, body)
        @transport.request(
          "POST",
          "/payments/#{Transport.escape(id)}/refunds",
          body: body
        )
      end

      # List till shifts.
      #
      # @param limit [Integer, nil]
      # @param cursor [String, nil]
      # @param location_id [String, nil]
      # @return [Hash] {Types::CashShiftList}
      # @raise [Wonkka::Error] when the API refuses the request
      def list_cash_shifts(limit: nil, cursor: nil, location_id: nil)
        @transport.request(
          "GET",
          "/cash-shifts",
          query: { "limit" => limit, "cursor" => cursor, "location_id" => location_id }
        )
      end

      # Retrieve a till shift.
      #
      # @param id [String]
      # @param location_id [String, nil]
      # @return [Hash] {Types::CashShiftDetail}
      # @raise [Wonkka::Error] when the API refuses the request
      def retrieve_cash_shift(id, location_id: nil)
        @transport.request(
          "GET",
          "/cash-shifts/#{Transport.escape(id)}",
          query: { "location_id" => location_id }
        )
      end

      # List refunds.
      #
      # @param limit [Integer, nil]
      # @param cursor [String, nil]
      # @param location_id [String, nil]
      # @param payment_id [String, nil]
      # @param status [String, nil] `"pending"` | `"completed"` | `"failed"` | `"in_review"`
      # @return [Hash] {Types::RefundList}
      # @raise [Wonkka::Error] when the API refuses the request
      def list_refunds(limit: nil, cursor: nil, location_id: nil, payment_id: nil, status: nil)
        @transport.request(
          "GET",
          "/refunds",
          query: { "limit" => limit, "cursor" => cursor, "location_id" => location_id, "payment_id" => payment_id, "status" => status }
        )
      end

      # Retrieve a refund.
      #
      # @param id [String]
      # @return [Hash] {Types::Refund}
      # @raise [Wonkka::Error] when the API refuses the request
      def retrieve_refund(id)
        @transport.request("GET", "/refunds/#{Transport.escape(id)}")
      end

      # List disputes.
      #
      # @param limit [Integer, nil]
      # @param cursor [String, nil]
      # @param location_id [String, nil]
      # @param payment_id [String, nil]
      # @param status [String, nil] `"open"` | `"won"` | `"lost"`
      # @return [Hash] {Types::DisputeList}
      # @raise [Wonkka::Error] when the API refuses the request
      def list_disputes(limit: nil, cursor: nil, location_id: nil, payment_id: nil, status: nil)
        @transport.request(
          "GET",
          "/disputes",
          query: { "limit" => limit, "cursor" => cursor, "location_id" => location_id, "payment_id" => payment_id, "status" => status }
        )
      end

      # Retrieve a dispute.
      #
      # @param id [String]
      # @return [Hash] {Types::Dispute}
      # @raise [Wonkka::Error] when the API refuses the request
      def retrieve_dispute(id)
        @transport.request("GET", "/disputes/#{Transport.escape(id)}")
      end
    end

    class WorkOrders
      # @api private
      def initialize(transport)
        @transport = transport
      end

      # List work order stages.
      #
      # @param location_id [String, nil]
      # @return [Hash] {Types::WorkOrderStageList}
      # @raise [Wonkka::Error] when the API refuses the request
      def list_stages(location_id: nil)
        @transport.request(
          "GET",
          "/work-order-stages",
          query: { "location_id" => location_id }
        )
      end

      # List asset kinds.
      #
      # @param location_id [String, nil]
      # @return [Hash] {Types::AssetKindList}
      # @raise [Wonkka::Error] when the API refuses the request
      def list_asset_kinds(location_id: nil)
        @transport.request(
          "GET",
          "/asset-kinds",
          query: { "location_id" => location_id }
        )
      end

      # List assets.
      #
      # @param limit [Integer, nil]
      # @param cursor [String, nil]
      # @param location_id [String, nil]
      # @param customer_id [String, nil]
      # @param kind_id [String, nil]
      # @param updated_after [String, nil]
      # @return [Hash] {Types::AssetList}
      # @raise [Wonkka::Error] when the API refuses the request
      def list_assets(limit: nil, cursor: nil, location_id: nil, customer_id: nil, kind_id: nil, updated_after: nil)
        @transport.request(
          "GET",
          "/assets",
          query: { "limit" => limit, "cursor" => cursor, "location_id" => location_id, "customer_id" => customer_id, "kind_id" => kind_id, "updated_after" => updated_after }
        )
      end

      # Retrieve an asset.
      #
      # @param id [String]
      # @return [Hash] {Types::Asset}
      # @raise [Wonkka::Error] when the API refuses the request
      def retrieve_asset(id)
        @transport.request("GET", "/assets/#{Transport.escape(id)}")
      end

      # Create an asset.
      #
      # @param body [Hash] {Types::AssetCreate}
      # @return [Hash] {Types::Asset}
      # @raise [Wonkka::Error] when the API refuses the request
      def create_asset(body)
        @transport.request(
          "POST",
          "/assets",
          body: body
        )
      end

      # Update an asset.
      #
      # @param id [String]
      # @param body [Hash] {Types::AssetUpdate}
      # @return [Hash] {Types::Asset}
      # @raise [Wonkka::Error] when the API refuses the request
      def update_asset(id, body)
        @transport.request(
          "PUT",
          "/assets/#{Transport.escape(id)}",
          body: body
        )
      end

      # List work orders.
      #
      # @param limit [Integer, nil]
      # @param cursor [String, nil]
      # @param location_id [String, nil]
      # @param customer_id [String, nil]
      # @param asset_id [String, nil]
      # @param stage_id [String, nil]
      # @param status [String, nil] `"open"` | `"delivered"` | `"canceled"`
      # @param updated_after [String, nil]
      # @return [Hash] {Types::WorkOrderList}
      # @raise [Wonkka::Error] when the API refuses the request
      def list(limit: nil, cursor: nil, location_id: nil, customer_id: nil, asset_id: nil, stage_id: nil, status: nil, updated_after: nil)
        @transport.request(
          "GET",
          "/work-orders",
          query: { "limit" => limit, "cursor" => cursor, "location_id" => location_id, "customer_id" => customer_id, "asset_id" => asset_id, "stage_id" => stage_id, "status" => status, "updated_after" => updated_after }
        )
      end

      # Retrieve a work order.
      #
      # @param id [String]
      # @return [Hash] {Types::WorkOrder}
      # @raise [Wonkka::Error] when the API refuses the request
      def retrieve(id)
        @transport.request("GET", "/work-orders/#{Transport.escape(id)}")
      end

      # Create a work order.
      #
      # @param body [Hash] {Types::WorkOrderCreate}
      # @return [Hash] {Types::WorkOrder}
      # @raise [Wonkka::Error] when the API refuses the request
      def create(body)
        @transport.request(
          "POST",
          "/work-orders",
          body: body
        )
      end

      # Update a work order.
      #
      # @param id [String]
      # @param body [Hash] {Types::WorkOrderUpdate}
      # @return [Hash] {Types::WorkOrder}
      # @raise [Wonkka::Error] when the API refuses the request
      def update(id, body)
        @transport.request(
          "PUT",
          "/work-orders/#{Transport.escape(id)}",
          body: body
        )
      end

      # Add an item to a work order.
      #
      # @param id [String]
      # @param body [Hash] {Types::WorkOrderItemCreate}
      # @return [Hash] {Types::WorkOrder}
      # @raise [Wonkka::Error] when the API refuses the request
      def add_item(id, body)
        @transport.request(
          "POST",
          "/work-orders/#{Transport.escape(id)}/items",
          body: body
        )
      end

      # Update a work order item.
      #
      # @param id [String]
      # @param body [Hash] {Types::WorkOrderItemUpdate}
      # @return [Hash] {Types::WorkOrder}
      # @raise [Wonkka::Error] when the API refuses the request
      def update_item(id, body)
        @transport.request(
          "POST",
          "/work-orders/#{Transport.escape(id)}/items/update",
          body: body
        )
      end

      # Delete a work order item.
      #
      # @param id [String]
      # @param body [Hash] {Types::WorkOrderItemDelete}
      # @return [Hash] {Types::WorkOrder}
      # @raise [Wonkka::Error] when the API refuses the request
      def delete_item(id, body)
        @transport.request(
          "POST",
          "/work-orders/#{Transport.escape(id)}/items/delete",
          body: body
        )
      end

      # Send a work order's quote.
      #
      # @param id [String]
      # @param body [Hash] {Types::SendWorkOrderQuoteBody}
      # @return [Hash] {Types::WorkOrder}
      # @raise [Wonkka::Error] when the API refuses the request
      def send_quote(id, body)
        @transport.request(
          "POST",
          "/work-orders/#{Transport.escape(id)}/quote",
          body: body
        )
      end

      # Record answers to a work order's items.
      #
      # @param id [String]
      # @param body [Hash] {Types::WorkOrderDecisions}
      # @return [Hash] {Types::WorkOrder}
      # @raise [Wonkka::Error] when the API refuses the request
      def decide_items(id, body)
        @transport.request(
          "POST",
          "/work-orders/#{Transport.escape(id)}/decisions",
          body: body
        )
      end

      # Move a work order to another stage.
      #
      # @param id [String]
      # @param body [Hash] {Types::WorkOrderMove}
      # @return [Hash] {Types::WorkOrder}
      # @raise [Wonkka::Error] when the API refuses the request
      def move(id, body)
        @transport.request(
          "POST",
          "/work-orders/#{Transport.escape(id)}/move",
          body: body
        )
      end

      # Record a work order's payment collected elsewhere.
      #
      # @param id [String]
      # @param body [Hash] {Types::WorkOrderPayment}
      # @return [Hash] {Types::WorkOrder}
      # @raise [Wonkka::Error] when the API refuses the request
      def record_payment(id, body)
        @transport.request(
          "POST",
          "/work-orders/#{Transport.escape(id)}/payments",
          body: body
        )
      end
    end

    class DiningRoom
      # @api private
      def initialize(transport)
        @transport = transport
      end

      # List tables.
      #
      # @param location_id [String, nil]
      # @return [Hash] {Types::DiningTableList}
      # @raise [Wonkka::Error] when the API refuses the request
      def list_tables(location_id: nil)
        @transport.request(
          "GET",
          "/tables",
          query: { "location_id" => location_id }
        )
      end

      # Retrieve the dining room's settings.
      #
      # @param location_id [String, nil]
      # @return [Hash] {Types::DiningSettings}
      # @raise [Wonkka::Error] when the API refuses the request
      def retrieve_dining_settings(location_id: nil)
        @transport.request(
          "GET",
          "/dining-settings",
          query: { "location_id" => location_id }
        )
      end

      # List table bills.
      #
      # @param limit [Integer, nil]
      # @param cursor [String, nil]
      # @param location_id [String, nil]
      # @param status [String, nil] `"open"` | `"closed"`
      # @param table_id [String, nil]
      # @param opened_after [String, nil]
      # @return [Hash] {Types::TableBillList}
      # @raise [Wonkka::Error] when the API refuses the request
      def list_table_bills(limit: nil, cursor: nil, location_id: nil, status: nil, table_id: nil, opened_after: nil)
        @transport.request(
          "GET",
          "/table-bills",
          query: { "limit" => limit, "cursor" => cursor, "location_id" => location_id, "status" => status, "table_id" => table_id, "opened_after" => opened_after }
        )
      end

      # Retrieve a table bill.
      #
      # @param id [String]
      # @return [Hash] {Types::TableBill}
      # @raise [Wonkka::Error] when the API refuses the request
      def retrieve_table_bill(id)
        @transport.request("GET", "/table-bills/#{Transport.escape(id)}")
      end

      # Open a table's bill.
      #
      # @param body [Hash] {Types::TableBillCreate}
      # @param location_id [String, nil]
      # @return [Hash] {Types::TableBill}
      # @raise [Wonkka::Error] when the API refuses the request
      def open_table_bill(body, location_id: nil)
        @transport.request(
          "POST",
          "/table-bills",
          query: { "location_id" => location_id },
          body: body
        )
      end

      # Update a table bill.
      #
      # @param id [String]
      # @param body [Hash] {Types::TableBillUpdate}
      # @return [Hash] {Types::TableBill}
      # @raise [Wonkka::Error] when the API refuses the request
      def update_table_bill(id, body)
        @transport.request(
          "POST",
          "/table-bills/#{Transport.escape(id)}",
          body: body
        )
      end

      # Order for a table.
      #
      # @param id [String]
      # @param body [Hash] {Types::TableBillOrder}
      # @return [Hash] {Types::Order}
      # @raise [Wonkka::Error] when the API refuses the request
      def create_table_bill_order(id, body)
        @transport.request(
          "POST",
          "/table-bills/#{Transport.escape(id)}/orders",
          body: body
        )
      end

      # Move a bill to another table.
      #
      # @param id [String]
      # @param body [Hash] {Types::TableBillMove}
      # @return [Hash] {Types::TableBill}
      # @raise [Wonkka::Error] when the API refuses the request
      def move_table_bill(id, body)
        @transport.request(
          "POST",
          "/table-bills/#{Transport.escape(id)}/move",
          body: body
        )
      end

      # Record a table's payment.
      #
      # @param id [String]
      # @param body [Hash] {Types::TableBillPayment}
      # @return [Hash] {Types::TableBill}
      # @raise [Wonkka::Error] when the API refuses the request
      def record_table_bill_payment(id, body)
        @transport.request(
          "POST",
          "/table-bills/#{Transport.escape(id)}/payments",
          body: body
        )
      end

      # Close a table's bill.
      #
      # @param id [String]
      # @param body [Hash] {Types::CloseTableBillBody}
      # @return [Hash] {Types::TableBill}
      # @raise [Wonkka::Error] when the API refuses the request
      def close_table_bill(id, body)
        @transport.request(
          "POST",
          "/table-bills/#{Transport.escape(id)}/close",
          body: body
        )
      end

      # Retrieve the free times for a table.
      #
      # @param location_id [String, nil]
      # @param date [String]
      # @param guests [Integer]
      # @param area_id [String, nil]
      # @return [Hash] {Types::TableAvailability}
      # @raise [Wonkka::Error] when the API refuses the request
      def retrieve_table_availability(location_id: nil, date:, guests:, area_id: nil)
        @transport.request(
          "GET",
          "/table-availability",
          query: { "location_id" => location_id, "date" => date, "guests" => guests, "area_id" => area_id }
        )
      end

      # List table reservations.
      #
      # @param limit [Integer, nil]
      # @param cursor [String, nil]
      # @param location_id [String, nil]
      # @param status [String, nil] `"awaiting_deposit"` | `"confirmed"` | `"seated"` | `"no_show"` | `"canceled"`
      # @param starts_after [String, nil]
      # @param starts_before [String, nil]
      # @param customer_id [String, nil]
      # @return [Hash] {Types::TableReservationList}
      # @raise [Wonkka::Error] when the API refuses the request
      def list_table_reservations(limit: nil, cursor: nil, location_id: nil, status: nil, starts_after: nil, starts_before: nil, customer_id: nil)
        @transport.request(
          "GET",
          "/table-reservations",
          query: { "limit" => limit, "cursor" => cursor, "location_id" => location_id, "status" => status, "starts_after" => starts_after, "starts_before" => starts_before, "customer_id" => customer_id }
        )
      end

      # Retrieve a table reservation.
      #
      # @param id [String]
      # @return [Hash] {Types::TableReservation}
      # @raise [Wonkka::Error] when the API refuses the request
      def retrieve_table_reservation(id)
        @transport.request("GET", "/table-reservations/#{Transport.escape(id)}")
      end

      # Reserve a table.
      #
      # @param body [Hash] {Types::TableReservationCreate}
      # @param location_id [String, nil]
      # @return [Hash] {Types::TableReservation}
      # @raise [Wonkka::Error] when the API refuses the request
      def create_table_reservation(body, location_id: nil)
        @transport.request(
          "POST",
          "/table-reservations",
          query: { "location_id" => location_id },
          body: body
        )
      end

      # Update a table reservation.
      #
      # @param id [String]
      # @param body [Hash] {Types::TableReservationUpdate}
      # @return [Hash] {Types::TableReservation}
      # @raise [Wonkka::Error] when the API refuses the request
      def update_table_reservation(id, body)
        @transport.request(
          "POST",
          "/table-reservations/#{Transport.escape(id)}",
          body: body
        )
      end

      # Cancel a table reservation.
      #
      # @param id [String]
      # @param body [Hash] {Types::TableReservationCancel}
      # @return [Hash] {Types::TableReservation}
      # @raise [Wonkka::Error] when the API refuses the request
      def cancel_table_reservation(id, body)
        @transport.request(
          "POST",
          "/table-reservations/#{Transport.escape(id)}/cancel",
          body: body
        )
      end

      # Seat a table reservation.
      #
      # @param id [String]
      # @param body [Hash] {Types::TableReservationSeat}
      # @return [Hash] {Types::TableReservation}
      # @raise [Wonkka::Error] when the API refuses the request
      def seat_table_reservation(id, body)
        @transport.request(
          "POST",
          "/table-reservations/#{Transport.escape(id)}/seat",
          body: body
        )
      end

      # Mark a table reservation as a no-show.
      #
      # @param id [String]
      # @param body [Hash] {Types::MarkTableReservationNoShowBody}
      # @return [Hash] {Types::TableReservation}
      # @raise [Wonkka::Error] when the API refuses the request
      def mark_table_reservation_no_show(id, body)
        @transport.request(
          "POST",
          "/table-reservations/#{Transport.escape(id)}/no-show",
          body: body
        )
      end
    end

    class Invoices
      # @api private
      def initialize(transport)
        @transport = transport
      end

      # List invoices.
      #
      # @param limit [Integer, nil]
      # @param cursor [String, nil]
      # @param location_id [String, nil]
      # @param kind [String, nil] `"invoice"` | `"credit_note"`
      # @param payment_id [String, nil]
      # @param customer_id [String, nil]
      # @return [Hash] {Types::InvoiceList}
      # @raise [Wonkka::Error] when the API refuses the request
      def list(limit: nil, cursor: nil, location_id: nil, kind: nil, payment_id: nil, customer_id: nil)
        @transport.request(
          "GET",
          "/invoices",
          query: { "limit" => limit, "cursor" => cursor, "location_id" => location_id, "kind" => kind, "payment_id" => payment_id, "customer_id" => customer_id }
        )
      end

      # Retrieve an invoice.
      #
      # @param id [String]
      # @return [Hash] {Types::Invoice}
      # @raise [Wonkka::Error] when the API refuses the request
      def retrieve(id)
        @transport.request("GET", "/invoices/#{Transport.escape(id)}")
      end
    end

    class Webhooks
      # @api private
      def initialize(transport)
        @transport = transport
      end

      # List webhook endpoints.
      #
      # @param limit [Integer, nil]
      # @param cursor [String, nil]
      # @return [Hash] {Types::WebhookEndpointList}
      # @raise [Wonkka::Error] when the API refuses the request
      def list_endpoints(limit: nil, cursor: nil)
        @transport.request(
          "GET",
          "/webhook-endpoints",
          query: { "limit" => limit, "cursor" => cursor }
        )
      end

      # Create a webhook endpoint.
      #
      # @param body [Hash] {Types::WebhookEndpointCreate}
      # @return [Hash] {Types::WebhookEndpointCreated}
      # @raise [Wonkka::Error] when the API refuses the request
      def create_endpoint(body)
        @transport.request(
          "POST",
          "/webhook-endpoints",
          body: body
        )
      end

      # Update a webhook endpoint.
      #
      # @param id [String]
      # @param body [Hash] {Types::WebhookEndpointUpdate}
      # @return [Hash] {Types::WebhookEndpoint}
      # @raise [Wonkka::Error] when the API refuses the request
      def update_endpoint(id, body)
        @transport.request(
          "PUT",
          "/webhook-endpoints/#{Transport.escape(id)}",
          body: body
        )
      end

      # Delete a webhook endpoint.
      #
      # @param id [String]
      # @param body [Hash] {Types::DeleteWebhookEndpointBody}
      # @return [Hash] {Types::WebhookEndpointDeleted}
      # @raise [Wonkka::Error] when the API refuses the request
      def delete_endpoint(id, body)
        @transport.request(
          "POST",
          "/webhook-endpoints/#{Transport.escape(id)}/delete",
          body: body
        )
      end

      # Send a test event.
      #
      # @param id [String]
      # @param body [Hash] {Types::SendTestWebhookBody}
      # @return [Hash] {Types::WebhookTest}
      # @raise [Wonkka::Error] when the API refuses the request
      def send_test(id, body)
        @transport.request(
          "POST",
          "/webhook-endpoints/#{Transport.escape(id)}/test",
          body: body
        )
      end

      # List an endpoint's deliveries.
      #
      # @param id [String]
      # @param limit [Integer, nil]
      # @param cursor [String, nil]
      # @param status [String, nil] `"pending"` | `"delivered"` | `"failed"`
      # @return [Hash] {Types::WebhookDeliveryList}
      # @raise [Wonkka::Error] when the API refuses the request
      def list_deliveries(id, limit: nil, cursor: nil, status: nil)
        @transport.request(
          "GET",
          "/webhook-endpoints/#{Transport.escape(id)}/deliveries",
          query: { "limit" => limit, "cursor" => cursor, "status" => status }
        )
      end

      # Send a delivery again.
      #
      # @param id [String]
      # @param body [Hash] {Types::RetryWebhookDeliveryBody}
      # @return [Hash] {Types::WebhookDelivery}
      # @raise [Wonkka::Error] when the API refuses the request
      def retry_delivery(id, body)
        @transport.request(
          "POST",
          "/webhook-deliveries/#{Transport.escape(id)}/retry",
          body: body
        )
      end
    end

    class Events
      # @api private
      def initialize(transport)
        @transport = transport
      end

      # List events.
      #
      # @param limit [Integer, nil]
      # @param cursor [String, nil]
      # @param type [String, nil] `"order.created"` | `"order.updated"` | `"order.overdue"` | `"order_intake.updated"` | `"product.created"` | `"product.updated"` | `"product.deleted"` | `"product.stock_changed"` | `"table_bill.opened"` | `"table_bill.updated"` | `"table_bill.closed"` | `"table_reservation.created"` | `"table_reservation.updated"` | `"booking.created"` | `"booking.updated"` | `"class_session.created"` | `"class_session.updated"` | `"enrollment.created"` | `"enrollment.updated"` | `"enrollment.waitlist_offered"` | `"membership.created"` | `"membership.updated"` | `"membership.payment_due"` | `"membership.payment_paid"` | `"membership.expired"` | `"membership.plan_change_requested"` | `"membership.renewal_requested"` | `"check_in.created"` | `"work_order.created"` | `"work_order.updated"` | `"asset.created"` | `"asset.updated"` | `"service.created"` | `"service.updated"` | `"professional.created"` | `"professional.updated"` | `"block.created"` | `"block.deleted"` | `"customer.created"` | `"customer.updated"` | `"record.completed"` | `"conversation.handoff_requested"` | `"conversation.resolved"` | `"message.received"` | `"survey.responded"` | `"payment.created"` | `"payment.paid"` | `"payment.failed"` | `"payment.expired"` | `"payment.canceled"` | `"payment.refunded"` | `"payment.review_required"` | `"payment.disputed"` | `"invoice.issued"` | `"credit_note.issued"`
      # @return [Hash] {Types::EventList}
      # @raise [Wonkka::Error] when the API refuses the request
      def list(limit: nil, cursor: nil, type: nil)
        @transport.request(
          "GET",
          "/events",
          query: { "limit" => limit, "cursor" => cursor, "type" => type }
        )
      end
    end
  end

  # The Wonkka API. `Wonkka::Client.new(api_key)`, then a method per
  # endpoint, grouped by resource: `client.products.list`.
  class Client
    # @return [Resources::Account]
    attr_reader :account
    # @return [Resources::Locations]
    attr_reader :locations
    # @return [Resources::Products]
    attr_reader :products
    # @return [Resources::Discounts]
    attr_reader :discounts
    # @return [Resources::Customers]
    attr_reader :customers
    # @return [Resources::Records]
    attr_reader :records
    # @return [Resources::Conversations]
    attr_reader :conversations
    # @return [Resources::Surveys]
    attr_reader :surveys
    # @return [Resources::Assistant]
    attr_reader :assistant
    # @return [Resources::Orders]
    attr_reader :orders
    # @return [Resources::Bookings]
    attr_reader :bookings
    # @return [Resources::Classes]
    attr_reader :classes
    # @return [Resources::Enrollments]
    attr_reader :enrollments
    # @return [Resources::Memberships]
    attr_reader :memberships
    # @return [Resources::Access]
    attr_reader :access
    # @return [Resources::Payments]
    attr_reader :payments
    # @return [Resources::WorkOrders]
    attr_reader :work_orders
    # @return [Resources::DiningRoom]
    attr_reader :dining_room
    # @return [Resources::Invoices]
    attr_reader :invoices
    # @return [Resources::Webhooks]
    attr_reader :webhooks
    # @return [Resources::Events]
    attr_reader :events

    # @param api_key [String] a key of the workspace; one that starts with
    #   `wk_test_` talks to the sandbox
    # @param base_url [String]
    # @param timeout [Numeric] seconds to wait for each answer
    # @param max_retries [Integer] how many times a request that failed on
    #   the way or on Wonkka's side is sent again; 0 never retries
    def initialize(
      api_key,
      base_url: DEFAULT_BASE_URL,
      timeout: DEFAULT_TIMEOUT,
      max_retries: DEFAULT_MAX_RETRIES
    )
      transport = Transport.new(api_key, base_url, timeout, max_retries)
      @account = Resources::Account.new(transport)
      @locations = Resources::Locations.new(transport)
      @products = Resources::Products.new(transport)
      @discounts = Resources::Discounts.new(transport)
      @customers = Resources::Customers.new(transport)
      @records = Resources::Records.new(transport)
      @conversations = Resources::Conversations.new(transport)
      @surveys = Resources::Surveys.new(transport)
      @assistant = Resources::Assistant.new(transport)
      @orders = Resources::Orders.new(transport)
      @bookings = Resources::Bookings.new(transport)
      @classes = Resources::Classes.new(transport)
      @enrollments = Resources::Enrollments.new(transport)
      @memberships = Resources::Memberships.new(transport)
      @access = Resources::Access.new(transport)
      @payments = Resources::Payments.new(transport)
      @work_orders = Resources::WorkOrders.new(transport)
      @dining_room = Resources::DiningRoom.new(transport)
      @invoices = Resources::Invoices.new(transport)
      @webhooks = Resources::Webhooks.new(transport)
      @events = Resources::Events.new(transport)
    end
  end
end
