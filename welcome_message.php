<?= $this->extend('Layout/Starter') ?>

<?= $this->section('content') ?>
<div class="row justify-content-center">
    <div class="col-lg-6">
        <?= $this->include('Layout/msgStatus') ?>
        <?php if (session()->getFlashdata('user_key')) : ?>
            <div class="alert alert-success" role="alert">
                Game : <?= session()->getFlashdata('game') ?> / <?= session()->getFlashdata('duration') ?> Hours<br>
                License :- 
                 <?php $keys = session()->getFlashdata('user_key');?>
        <strong class="key-sensi">
            <?php foreach ($keys as $key) :?>
                <?= $key?><br>
            <?php endforeach;?>
        </strong>
        <button class="btn btn-sm btn-outline-warning copy-btn" data-clipboard-text="<?php foreach ($keys as $key) :?><?= $key?><?= "\n"?><?php endforeach;?>"><i class="fa-solid fa-clipboard" style="color: #1100ff;"></i></button>
        <script>
            var keys = [<?php foreach ($keys as $key) :?>'<?= $key?>',<?php endforeach;?>];
        </script>
        <button class="btn btn-sm btn-outline-warning download-btn" onclick="downloadKeys('keys.txt')"><i class="fa-solid fa-file-arrow-down" style="color: #1100ff;"></i></button><br>
       
                Available for <?= session()->getFlashdata('max_devices') ?> Devices<br>
                <small>
                    <i>Duration will start when license login.</i><br>
                    <i class="bi bi-wallet"></i> Balance Reduce :
                    <span class="text-danger">-<?= session()->getFlashdata('fees') ?></span>
                    (Total left <?= $NAMAN ?> <?= $user->saldo ?>)
                </small>
            </div>
        <?php endif; ?>
        <div class="card">  
            <div class="card-header mb-3 p3 bg-danger text-white">
                <div class="row">
                    <div class="col pt-1">
                        CREATE LICENSE
                    </div>
                    <div class="col text-end">
                        <a class="btn btn-sm btn-outline-light" href="<?= site_url('keys') ?>"><i class="fa-solid fa-file-lines fa-fade" style="--fa-animation-duration: 5s; color: #11ff00;"></i> KEYS</a>
                            <a class="btn btn-outline-light btn-sm" href="<?= site_url('keys/name-generate') ?>"><i class="fa-solid fa-file-pen fa-flip" style="--fa-animation-duration: 8s; color: #00ffbb;"> </i></a>
                        <a class="btn btn-sm btn-outline-light" href="<?= site_url('Price') ?>"><i class="fa-solid fa-money-check-dollar-pen fa-flip" style="--fa-animation-duration: 3s; color: #eeff00;"></i> </a>
                    </div>
                </div>
            </div>
            <div class="card-body">
                <?= form_open() ?>

                <div class="row">
                    <div class="form-group col-lg-6 mb-3">
                        <label for="game" class="form-label">Games</label>
                        <?= form_dropdown(['class' => 'form-select', 'name' => 'game', 'id' => 'game'], $game, old('game') ?: '') ?>
                        <?php if ($validation->hasError('game')) : ?>
                            <small id="help-game" class="text-danger"><?= $validation->getError('game') ?></small>
                        <?php endif; ?>
                    </div>
       
        <div class="form-group col-lg-6 mb-3">
                    <label for="duration" class="form-label">Duration Of Key</label>
                    <?= form_dropdown(['class' => 'form-select', 'name' => 'duration', 'id' => 'duration'], $duration, old('duration') ?: '') ?>
                    <?php if ($validation->hasError('duration')) : ?>
                        <small id="help-duration" class="text-danger"><?= $validation->getError('duration') ?></small>
                    <?php endif; ?>
                        </div>    
                        
                    <div class="form-group col-lg-6 mb-3">
                   <label for="max_devices" class="form-label">Max Devices</label>
                   <input type="number" name="max_devices" id="max_devices" class="form-control" placeholder="1" value="<?= old('max_devices') ?: 1 ?>" min="1" max="100" required>
                        <?php if ($validation->hasError('game')) : ?>
                            <small id="help-max_devices" class="text-danger"><?= $validation->getError('max_devices') ?></small>
               <?php endif; ?>
                    </div>
               
                          <?php if (($user->level == 1) || ($user->level ==2)) { ?>
            <div class="form-group col-lg-6 mb-3">
                       <label for="bulk" class="form-label">ENTER BULK KEY NUMBER</label>
                      <input type="number" name="bulk" id="bulk" class="form-control" placeholder="1" value="<?= old('bulk') ?: 1 ?>" min="1" max="100" required>
                      <?php if ($validation->hasError('bulk')) : ?>
                 <small id="help-bulk" class="text-danger"><?= $validation->getError('bulk') ?></small>
                       <?php endif; ?>
                        </div>
             <?php } else { ?>
                   <div class="form-group col-lg-6 mb-3">
               <label for="bulk" class="form-label">ENTER BULK KEY NUMBER</label>
              <input type="number" name="bulk" id="bulk" class="form-control" placeholder="1" value="<?= old('bulk') ?: 1 ?>" min="1" max="10" required>
               <?php if ($validation->hasError('bulk')) : ?>
 <small id="help-bulk" class="text-danger"><?= $validation->getError('bulk') ?></small>
               <?php endif; ?>
                    </div>
                    <?php } ?>
                <div class="form-group mb-3">
                    <label for="estimation" class="form-label">TOTAL PRICES</label>
                    <div class="input-group mt-2">
                        <span class="input-group-text bg-warning"><strong><?= $NAMAN ?></strong></span>
                    <input type="text" id="estimation" class="form-control" placeholder="Your order will total" readonly>
                </div>
                </div>
                <div class="form-group">
                    <button type="submit" class="btn btn-outline-primary">GENERATE KEY</button>
                </div>
                 </div>
                <?= form_close() ?>
 
            </div>
        </div>
    </div>
</div>
<?= $this->endSection() ?>

<?= $this->section('js') ?>
<script>
    $(document).ready(function() {
        var price = JSON.parse('<?= $price ?>');
        getPrice(price);
        $("#max_devices, #bulk, #duration, #game").change(function() {
            getPrice(price);
        });
        function getPrice(price) {
            var price = price;
            var device = $("#max_devices").val();
            var durate = $("#duration").val();
            var bulk = $("#bulk").val();
            var gprice = price[durate];
            if (gprice != NaN) {
                var est278 = (device * gprice);
                var result = (est278 * bulk);
                $("#estimation").val(result);
            } else {
                $("#estimation").val('Estimation error');
            }
        }
    });
</script>

<script>
    $(document).ready(function() {
        new ClipboardJS('.copy-btn');
    });
</script>

<script src="https://cdn.jsdelivr.net/npm/clipboard@2.0.6/dist/clipboard.min.js"></script>


<script>
    function downloadKeys(filename) {
        var text = keys.join("\n");
        var element = document.createElement('a');
        element.setAttribute('href', 'data:text/plain;charset=utf-8,' + encodeURIComponent(text));
        element.setAttribute('download', filename);
        element.style.display = 'none';
        document.body.appendChild(element);
        element.click();
        document.body.removeChild(element);
    }
</script>

<?= $this->endSection() ?>