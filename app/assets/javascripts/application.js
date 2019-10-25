// This is a manifest file that'll be compiled into application.js, which will include all the files
// listed below.
//
// Any JavaScript/Coffee file within this directory, lib/assets/javascripts, or any plugin's
// vendor/assets/javascripts directory can be referenced here using a relative path.
//
// It's not advisable to add code directly here, but if you do, it'll appear at the bottom of the
// compiled file. JavaScript code in this file should be added after the last require_* statement.
//
// Read Sprockets README (https://github.com/rails/sprockets#sprockets-directives) for details
// about supported directives.
//
//= require rails-ujs
//= require jquery3
//= require popper
//= require cocoon
//= require bootstrap
//= require moment
//= require tempusdominus-bootstrap-4
//= require activestorage
//= require_tree .


// tooltips // ---------------------------------------------------------------------------
$(function() {
  $('[data-toggle=tooltip]').tooltip();
});

// load date(time) pickers // ------------------------------------------------------------
$(function() {
  // load plan.expires_on date picker
  var disabled_options = { format: 'DD/MMMM/YYYY' };
  var default_options = {...disabled_options, minDate: moment()};
  $('#datetimepicker_expires_on').find('input').prop('disabled') ?
    $('#datetimepicker_expires_on').datetimepicker(disabled_options) :
    $('#datetimepicker_expires_on').datetimepicker(default_options)
  // load training_sessions.date_and_time datetime pickers
  load_session_datetime_pickers();
});

function load_session_datetime_pickers() {
  var disabled_options = {
    format: 'dddd DD/MMMM/YYYY hh:mm A',
    icons: {
      time: 'fas fa-clock',
      date: 'fas fa-calendar-alt'
    }
  };
  var default_options = {...disabled_options, minDate: moment()};
  $('[id^=datetimepicker_date_and_time_]').each(function(index, element) {
    if ($(element).find('input').prop('disabled')) {
      $(element).datetimepicker(disabled_options)
    } else {
      $(element).datetimepicker(default_options)
    }
  });
}

// handle nested training sessions when editing plans // ---------------------------------
$(function() {
  function check_to_hide_or_show_add_link() {
    var sessions_limit = parseInt($('#displayed_sessions_limit').html());
    if ($('#training_sessions .nested-fields:visible').length == sessions_limit) {
      $('#training_sessions .links a').hide();
    } else {
      $('#training_sessions .links a').show();
    }
  }

  function increment_displayed_sessions() {
    var current_sessions = parseInt($('#displayed_sessions_current').html());
    $('#displayed_sessions_current').html(current_sessions + 1);
  }

  function decrement_displayed_sessions() {
    var current_sessions = parseInt($('#displayed_sessions_current').html());
    $('#displayed_sessions_current').html(current_sessions - 1);
  }

  function update_training_session_id(session) {
    var coccoon_id = session.find('label').prop('for').match(/\d+/)[0];
    var current_id = session.find('.input-group.date').prop('id');
    var new_id = current_id.replace('index_id', coccoon_id);
    $('#' + current_id).prop('id', new_id);
    $('#' + new_id + ' input').attr('data-target', '#' + new_id);
    $('#' + new_id + ' .input-group-append').attr('data-target', '#' + new_id);
  }

  $('#training_sessions').on('cocoon:after-insert', function() {
    update_training_session_id($('.nested-fields:last'));
    check_to_hide_or_show_add_link();
    increment_displayed_sessions();
    load_session_datetime_pickers();
  });

  $('#training_sessions').on('cocoon:after-remove', function() {
    check_to_hide_or_show_add_link();
    decrement_displayed_sessions();
  });

  check_to_hide_or_show_add_link();
  $('.nested-fields.border-primary').each(function(index, nested_session) {
    update_training_session_id($(nested_session));
  });
});

// validate new/edit modal for Assessments // --------------------------------------------
$(function() {
  $('.assessment-submit').click(function() {
    var form = $(this).parent().parent();
    form.find('.form-control').removeClass('is-invalid');
    var assessment_title = form.find('input:text');
    var assessment_description = form.find('textarea');
    var assessment_submit_btn = form.find('.btn:submit');
    if ( $.trim(assessment_title.val()) == '' ) {
      assessment_title.addClass('is-invalid');
      assessment_title.focus();
      return false;
    }
    else if ( $.trim(assessment_description.val()) == '' ) {
      assessment_description.addClass('is-invalid');
      assessment_description.focus();
      return false;
    }
    else { return true; }
  });
});

// validate new Plan notification // -----------------------------------------------------
$(function() {
  $('.notification-submit').click(function() {
    var check_for_client = $('#notification_recipients_client').prop('checked');
    var check_for_trainer = $('#notification_recipients_trainer').prop('checked');
    if ( !check_for_client && !check_for_trainer ) {
      $('#notification_recipients_client').focus();
      return false;
    }
    else { return true; }
  });
});

// flip collapsibles' icon // ------------------------------------------------------------
$(function() {
  $('[id^=accordion-].accordion').on('shown.bs.collapse', function() {
    $(this).find('.show').parent().find('i').first().addClass('fa-caret-up');
  })
  $('[id^=accordion-].accordion').on('hidden.bs.collapse', function() {
    $(this).find('i').removeClass('fa-caret-up');
  })
});
