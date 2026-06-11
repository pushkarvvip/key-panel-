<?php  if ($user->level == null) {  exit();  } ?>             

<?= $this->extend('Layout/Starter')?>

<?= $this->section('content')?>
<div class="row justify-content-center"
<div class="row">
    <div class="col-lg-12">
        <?= $this->include('Layout/msgStatus')?>
    </div>
    <div class="col-lg-6">
        <div class="card mb-3">
            <div class="card-header bg-danger text-white p-3">
                Generate <?= $title?>
            </div>
            <div class="card-body">
                <?= form_open()?>
              <div class="row"><div class="form-group mb-3">
                    <label for="set_level" class="form-label">SET ACCOUNT LEVEL</label>
                    <?= form_dropdown(['class' => 'form-select', 'name' => 'set_level', 'id' => 'set_level'], $set_level, old('set_level')?: '')?>
                    <?php if ($validation->hasError('set_level')) :?>
                        <small id="help-set_level" class="text-danger"><?= $validation->getError('set_level')?></small>
                    <?php endif;?>
                </div>
                <div class="form-group mb-3">
                    <label for="used_limit">SET REFERRAL USED LIMIT </label>
                        <input type="number" class="form-control" name="used_limit" id="used_limit" min="1" max="10" value="1">
                    <?php if ($validation->hasError('used_limit')) :?>
                        <small id="help-used_limit" class="text-danger"><?= $validation->getError('used_limit')?></small>
                    <?php endif;?>
                   </div>

              <div class="form-group mb-3">
                    <label for="set_saldo">ENTER BALANCE</label>
                    <div class="input-group mt-2">
                        <span class="input-group-text bg-warning"><strong><?= $Naman?></strong></i></span>
                        <input type="number" class="form-control" name="set_saldo" id="set_saldo" minlength="1" maxlength="15" value="100">
                    <?php if ($validation->hasError('set_saldo')) :?>
                        <small id="help-set_saldo" class="text-danger"><?= $validation->getError('set_saldo')?></small>
                    <?php endif;?>
                </div>
                   </div>
                <div class="form-group">
                    <button type="submit" class="btn btn-outline-primary">CREATE CODE</button>
                </div>
                <?= form_close()?>
            </div>
            </div>
        </div>
    </div>
    <div class="col-lg-6">
        <?php if ($code) :?>
            <div class="card mb-3">
                <div class="card-header bg-success text-white p-3">
                    History Generate - Total <?= $total_code?>
                </div>
                <div class="card-body">
                    <div class="table-responsive">
                        <table class="table table-bordered table-hover text-center" style="width:100%">
                            <thead>
                                <tr>
                                    <th>#</th>
                                    <th>REFERRAL HASHED</th>
                                    <th>REFERRAL CODE</th>
                                    <th>LEVEL</th>
                                    <th>BALANCE</th>
                                    <th>TOTAL USED</th>
                                    <th>TOTAL LIMIT</th>
                                    <th>CREATE BY</th>
                                </tr>
                            </thead>
                            <tbody>
                                <?php foreach ($code as $c) :?>
                                    <tr>
                                        <td><?= $c['id_reff']?></td>
                                        <td><?= substr($c['code'], 2,10)?></td>
                                        <td><span class="text-success h5 blur"><strong><?= $c['Ucode']?></strong></span></td>
                      <td><span class="text-primary"><?php if ($c['set_level'] == 2):?> ADMIN<?php else:?>RESELLER<?php endif;?></span></td>
                                        <td> <?= $Naman?>  <?= $c['set_saldo']?></td>
                                        <td><?= $c['used_limit']?: '&mdash;'?></td>
                                        <td><?= $c['max_limit']?: '&mdash;'?></td>
                                        <td><?= $c['created_by']?></td>
                                    </tr>
                                <?php endforeach;?>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        <?php endif;?>
    </div>
</div>
</div>

<script>
  const ucodeTds = document.querySelectorAll('td span.text-success.h5.blur strong');

  ucodeTds.forEach((td) => {
      td.addEventListener('mouseout', () => {
      td.classList.add('blur-in');
    });

    td.addEventListener('mouseover', () => {
      td.classList.remove('blur-in');
    });
 });
</script>

<style>
  .blur {
    filter: blur(0px);
    transition: filter 0.5s;
  }

  .blur-in {
    filter: blur(4px);
  }
</style> 

<?= $this->endSection()?>