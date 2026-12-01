GameplayTuning = {
    -- Feel and progression. All values are intentionally exposed for playtests.
    AIM_FINE_SPEED = 38,
    AIM_MAX_SPEED = 125,
    AIM_FINE_SECONDS = 0.14,
    AIM_ACCEL_SECONDS = 0.25,
    -- Tilt from neutral in either direction that reaches the board edge.
    TILT_BOARD_EDGE_DEGREES = 22.5,
    TILT_FILTER_SPEED = 14,
    -- Small changes in filtered tilt that can be absorbed without moving aim.
    TILT_AIM_DEADBAND_DEGREES = 1,
    TILT_BUTTON_OVERRIDE_DEGREES = 2,
    DEBUG_SHOW_FPS = false,

    -- Menu knife tip positions on the illustrated boards.
    MENU_KNIFE_LEFT_X = 117,
    MENU_KNIFE_RIGHT_X = 245,
    MENU_KNIFE_Y = 150,
    MENU_KNIFE_SCALE = 0.75,
    MENU_KNIFE_BOB_PIXELS = 6,
    MENU_KNIFE_BOB_SECONDS = 1.1,
    MENU_KNIFE_GLIDE_SECONDS = 0.3,

    VEGETABLE_COMPLETE_BONUS = 100,
    POTATO_ROLL_FRAMES = 4,
    PERFECT_SLICE_WIDTH = 4,
    CLEAN_SLICE_WIDTH = 12,
    COMBO_STEP = 6,
    MAX_COMBO_MULTIPLIER = 2,
    RANK_COOK_SCORE = 2500,
    RANK_CHEF_SCORE = 6500,
    RANK_MASTER_SCORE = 12000,
    MUSIC_DUCK_SECONDS = 0.14,
    MAX_SLICE_EFFECTS = 8,
    MAX_CRUMBS = 20,
    SLICE_LIFETIME = 0.85,
    CUT_FEEDBACK_SECONDS = 0.85,
    SELECT_SOUND_VOLUME = 0.7,
    MENU_MUSIC_VOLUME = 0.28,
    GAME_MUSIC_VOLUME = 0.20,
    MUSIC_FADE_SECONDS = 0.35,
    MUSIC_BUFFER_SECONDS = 0.5,
    INGREDIENT_ENTER_SECONDS = 0.5,
    INGREDIENT_EXIT_SECONDS = 0.24,
    INGREDIENT_SLIDE_PIXELS = 440,
    CHOP_SAMPLE_VOLUME = 0.65,
    CHOP_PITCH_VARIATION = 0.06,
    CHALLENGE_SECONDS = 60,
    CHALLENGE_SPAWN_DELAY = 0.3,
    -- Relative travel: clockwise raises, counterclockwise lowers. Excess
    -- movement at either stop is discarded, so reversal responds immediately.
    KNIFE_TRAVEL_ANGLE = 30,
    -- Heights are fractions: 0 = down on the board, 1 = fully raised.
    KNIFE_READY_HEIGHT = 0.62,
    KNIFE_GUIDE_MIN_HEIGHT = 0.35,
    FOOD_COMPLETION_FRACTION = 0.05,

    -- Placement for the current artwork. Keep the original diagonal knife orientation.
    KNIFE_IMAGE_ROTATION = 0,
    KNIFE_IMAGE_SCALE = 1.0,
    -- Contact point on the cutting edge, as fractions of image dimensions.
    KNIFE_BLADE_ANCHOR_X = 0.807,
    KNIFE_BLADE_ANCHOR_Y = 0.44,
    KNIFE_LIFT = 30,
    -- Forward/back travel along the blade during a full crank stroke (pixels).
    KNIFE_STROKE_TRAVEL = 24,
    -- Horizontal change per vertical pixel along the blade's cutting edge.
    CUT_SLOPE = -0.45,
    CUT_REFERENCE_Y = 160,
    CARROT_X = 104,
    CARROT_Y = 103,
    CARROT_SCALE = 0.75,
    CARROT_BODY_START_X = 194,
    CARROT_BODY_END_X = 293,
    -- Board rectangle; BOARD_Y remains the knife's contact height.
    BOARD_LEFT = 34,
    BOARD_TOP = 106,
    BOARD_WIDTH = 332,
    BOARD_HEIGHT = 109,
    -- Working surface edges as fractions of the artwork width, excluding the handle.
    BOARD_FACE_LEFT = 0.19,
    BOARD_FACE_RIGHT = 0.965,
    BOARD_Y = 152,
    PLAYFIELD_OFFSET_Y = -8,
    GAME_FOOTER_Y = 208,

    -- Ingredient mechanics. Speed is full knife travels per second.
    TOMATO_MAX_SPEED = 3,
    TOMATO_CONTACT_HEIGHT = 0.65,
    TOMATO_SPEED_FILTER = 40,
    TOMATO_CRUSH_MULTIPLIER = 0.35,
    CUCUMBER_SLIP_MIN = 4,
    CUCUMBER_SLIP_MAX = 10,
    CUCUMBER_MAX_OFFSET = 24,
    POTATO_ROLL_CHANCE = 70,
    POTATO_MAX_ROLL = 9,
    FOOD_SETTLE_TIME = 0.18,
    ONION_LAYER_EVERY = 3,
    ONION_LAYER_SECONDS = 1.8,

    -- Fraction of travel remaining when the blade makes contact.
    CHOP_HEIGHT_THRESHOLD = 0.06,
}
