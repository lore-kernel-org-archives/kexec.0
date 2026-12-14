Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 034C3606A327
	for <kexec@archiver.kernel.org>; Mon, 14 Dec 2026 04:17:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1IjzXBu3;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V6bGoRm+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=eEzXIlXRsqr0pAY0kHxkFk/AB3XgJyLeYVY+zNsrqnw=; b=1IjzXBu33D65R1
	zsWJkPyomAQGgBP6kkAgmp04iO3uPBr//Ttrj6qB0u49OUWlwveu8m+L/oqDmfE60VmJcPiLSmdDa
	wilB9Xaj6+MwZm9oiPHzT8+BnQrIy5xi+kSoJlqBtjHWIhZ2BQtG8DYTiNhyMVMcaa7ZAMMeWL/N2
	hv2BVtgbGQsjVVX3qq2+rsSVSls9oMY3lmn+tcpkS8TnA1XnrvR0O6evtZp7uWnnYbyin4PWhjlw9
	V0bT2lTPbiWqPdq/70tCr8f8ZXAwKCADFiHDD7rXRCKtxwetAF32prOPuo4byWpKGtFUJZKLkmvIa
	eBiPyp6WfEWFhuUHaucA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcxVe-00000006Asq-23Iv;
	Mon, 14 Dec 2026 04:17:58 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcxVd-00000006Asc-1vN9
	for kexec@lists.infradead.org;
	Mon, 14 Dec 2026 04:17:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8C0C460A95;
	Mon, 14 Dec 2026 04:17:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 187FF1F00936;
	Mon, 14 Dec 2026 04:17:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797221876;
	bh=eEzXIlXRsqr0pAY0kHxkFk/AB3XgJyLeYVY+zNsrqnw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=V6bGoRm+HPs81w1nCDWGE9i5B9oFX1vYhnS8oyacJQcl6BFHLGQ14LYejT69xLIFC
	 jp8AwIKE+ZfNpfW11F7fkbXIEg/4Vl5ff7JX0PB9jVLbMX/lzK+S4kJV0zhYZO5x4V
	 Am4JLAh8dbEZUYcMJUMtFJRvwetn/ewuEnbi7QI16UwkLehIeTxE0hWLenKV/+s4SU
	 vLhtlYGRvIPyVvN6uYHay5M3O20Bd4ln7i5X9+jvPWjTOncrIYa2kblUQ+J8FWdX3h
	 eEHXZFvOJ3anKTAYfDUgF2DUM1qAq2RwAKX3dKoz26bDulwb89BQqNugLgiy+3WARm
	 Ztl+VVYL/LPbQ==
Message-ID: <sashiko-outbox-267785@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH printk v5 7/8] printk: Add unsafe flush points for
 panic+kexec and emergency_restart
To: "John Ogness" <john.ogness@linutronix.de>, "Petr Mladek" <pmladek@suse.com>
Cc: "Sergey Senozhatsky" <senozhatsky@chromium.org>, "Steven Rostedt" <rostedt@goodmis.org>, "Ryan
 Roberts" <ryan.roberts@arm.com>, "Breno Leitao" <leitao@debian.org>, printk@lists.linux.dev, "Andrew
 Morton" <akpm@linux-foundation.org>, "Baoquan He" <baoquan.he@linux.dev>, "Mike
 Rapoport" <rppt@kernel.org>, "Pasha Tatashin" <pasha.tatashin@soleen.com>, "Pratyush
 Yadav" <pratyush@kernel.org>, "Dave Young" <ruirui.yang@linux.dev>, "Oleg
 Nesterov" <oleg@redhat.com>, "Bradley Morgan" <include@grrlz.net>, "Pavel
 Tikhomirov" <ptikhomirov@virtuozzo.com>, =?utf-8?b?Q2hyaXN0aWFuIEJyYXVu?=
 =?utf-8?b?ZXIgKEFtdXRhYmxlKQ==?= <brauner@kernel.org>, =?utf-8?b?Q2Vu?=
 =?utf-8?b?IFpoYW5nIChNaWNyb3NvZnQp?= <blbllhy@gmail.com>, "Petr Pavlu" <petr.pavlu@suse.com>, kexec@lists.infradead.org
In-Reply-To: <20261213041727.551897-8-john.ogness@linutronix.de>
References: <20261213041727.551897-1-john.ogness@linutronix.de>
 <20261213041727.551897-8-john.ogness@linutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 04:17:54 +0000
X-BeenThere: kexec@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <kexec.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/kexec/>
List-Post: <mailto:kexec@lists.infradead.org>
List-Help: <mailto:kexec-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kexec>,
 <mailto:kexec-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "kexec" <kexec-bounces@lists.infradead.org>
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] printk: unlocked netconsole target_list walk and RT
  sleep-in-atomic on restart
- [Medium] crash: preemptible crash_kexec() breaks panic_cpu and
  panic_nbcon_pbufs
- [Medium] printk: nbcon_atomic_flush_unsafe() bypasses
  have_boot_console guard
- [Medium] printk: missing unsafe nbcon flush before panic_timeout delay
  in vpanic()
- [Medium] printk/kdump: unsafe nbcon flush called from NMI in
  __crash_kexec()
--

commit f8c2a84f988d6019dc70a5644363d0f7a83373f5
Author: John Ogness <john.ogness@linutronix.de>

printk: Add unsafe flush points for panic+kexec and emergency_restart

This commit calls nbcon_atomic_flush_unsafe(PR_FLUSH_REASON_RESTART) in
__crash_kexec() and emergency_restart() so that CON_NBCON_ATOMIC_UNSAFE
consoles can flush before kexec or emergency restart when their unsafe
policy permits.

> diff --git a/kernel/crash_core.c b/kernel/crash_core.c
> index d0bd2d0cf8990..ef1ca78f0f8a2 100644
> --- a/kernel/crash_core.c
> +++ b/kernel/crash_core.c
> @@ -140,6 +140,7 @@ void __noclone __crash_kexec(struct pt_regs *regs)
> =20
>  			crash_setup_regs(&fixed_regs, regs);
>  			crash_save_vmcoreinfo();
> +			nbcon_atomic_flush_unsafe(PR_FLUSH_REASON_RESTART);
>  			machine_crash_shutdown(&fixed_regs);
>  			crash_cma_clear_pending_dma();
>  			machine_kexec(kexec_crash_image);

[Severity: High]
Can calling nbcon_atomic_flush_unsafe() while secondary CPUs are still
running race with netconsole target_list mutations and break PREEMPT_RT
atomic-context rules?

Previously nbcon_atomic_flush_unsafe() was only called in vpanic() after
panic_other_cpus_shutdown() and debug_locks_off().  Here it runs before
machine_crash_shutdown() stops secondary CPUs, and the new call in
emergency_restart() also runs with live secondary CPUs on non-panic paths
such as SysRq-b or watchdogs.  When commit "netconsole: Perform unsafe
flushing on panic and emergency restart" enables the restart policies,
__nbcon_atomic_flush_pending_con() invokes netconsole_write() under
scoped_guard(irqsave) without acquiring con->device_lock (target_list_lock):

CPU0                                CPU1
__crash_kexec()                     drop_netconsole_target()
  nbcon_atomic_flush_unsafe()         spin_lock_irqsave(&target_list_lock)
    netconsole_write()                list_del(&nt->list)
      list_for_each_entry(nt, ...)    spin_unlock_irqrestore(...)
                                      netpoll_cleanup(&nt->np)
                                      config_item_put(...)  /* frees nt */
      netif_running(nt->np.dev)  <-- use-after-free

Because netconsole_write() walks plain non-RCU target_list without
target_list_lock while concurrent netdev or configfs operations mutate it
without nbcon ownership (in drop_netconsole_target(),
netconsole_netdev_event(), and netconsole_resume_work()), this can cause a
use-after-free, LIST_POISON1 fault, out-of-bounds traversal onto
target_cleanup_list, or an infinite self-loop that aborts kdump or hangs
emergency restart.

Separately, inside __nbcon_atomic_flush_pending_con()'s
scoped_guard(irqsave) (hard IRQs disabled even on PREEMPT_RT) and without
debug_locks_off(), netconsole_write() -> find_skb() calls alloc_skb()
(SLUB local_lock), skb_dequeue(&nt->skb_pool) (spinlock_t), and
netpoll_send_skb() (HARD_TX_LOCK), causing deterministic sleep-in-atomic
bugs and rt_mutex deadlocks on PREEMPT_RT.

[Severity: Medium]
Can nbcon_atomic_flush_unsafe() run here with preemption enabled when
entered through crash_kexec()?

Neither crash_kexec(), panic_try_start(), nor __crash_kexec() disables
preemption or interrupts before machine_crash_shutdown().  Callers such as
die() on loongarch, mips, and sh release die_lock with interrupts enabled
and call oops_exit() before calling crash_kexec(), and crash_kexec is also
exposed as a KF_DESTRUCTIVE BPF kfunc callable from sleepable BPF programs
under migrate_disable() alone.

Inside __nbcon_atomic_flush_pending_con(), nbcon_get_default_prio() is
evaluated before scoped_guard(irqsave) and interrupts are re-enabled
between records.  Migrating away from panic_cpu makes panic_on_this_cpu()
return false, skipping unsafe restart flushing and failing direct acquire
with -EPERM.  Same-CPU preemption between records also lets an nbcon
kthread whose device_lock leaves preemption enabled (such as drm_log)
acquire its console on panic_cpu and concurrently overwrite the single
global panic_nbcon_pbufs.

[Severity: Medium]
Can calling nbcon_atomic_flush_unsafe(PR_FLUSH_REASON_RESTART)
unconditionally in __crash_kexec() self-deadlock in NMI context?

__crash_kexec() runs in NMI context from nmi_panic() (such as
hardlockup_panic) and NMI kdump handlers, and neither __crash_kexec() nor
nbcon_check_unsafe() skips unsafe flushing when in_nmi() is true.  With
netconsole enabling NBCON_UF_POLICY_PANIC_RESTART, netconsole_write()
reaches non-NMI-safe locks that only mask IRQs, such as
down_trylock(&ni->dev_lock) in netpoll_poll_dev()
(raw_spin_lock_irqsave(&sem->lock)), skb_queue_tail(&npinfo->txq, skb),
and schedule_delayed_work() (pool->lock):

netpoll_poll_dev()
  down_trylock(&ni->dev_lock)
    raw_spin_lock_irqsave(&sem->lock)
    <NMI>
      nmi_panic() -> __crash_kexec()
        nbcon_atomic_flush_unsafe(PR_FLUSH_REASON_RESTART)
          ... -> netpoll_poll_dev()
            raw_spin_lock_irqsave(&sem->lock)  <-- spins forever

If the NMI interrupted the crashing CPU while it held one of those locks,
__crash_kexec() wedges permanently before machine_kexec() can boot the
kdump kernel.  Skipping unsafe PR_FLUSH_REASON_RESTART flushing when
in_nmi() is true would avoid wedging NMI-triggered kdump.

> diff --git a/kernel/reboot.c b/kernel/reboot.c
> index a93c23b9e1948..86060e9f0f6d1 100644
> --- a/kernel/reboot.c
> +++ b/kernel/reboot.c
> @@ -102,6 +102,7 @@ void emergency_restart(void)
>  	 */
>  	nbcon_cpu_emergency_enter();
>  	printk_trigger_flush();
> +	nbcon_atomic_flush_unsafe(PR_FLUSH_REASON_RESTART);
> =20
>  	machine_emergency_restart();
>  }

[Severity: Medium]
Does nbcon_atomic_flush_unsafe() here (and in __crash_kexec()) bypass the
have_boot_console guard while secondary CPUs are still active?

printk_get_console_flush_type() disables direct nbcon atomic flushing
whenever have_boot_console is set so nbcon consoles stay serialized by
console_lock with boot consoles that may map the same hardware.
__nbcon_atomic_flush_pending() does not check have_boot_console, and
console_is_usable_unsafe() returns true for every safe CON_NBCON console
even when unsafe_flush_policy is 0.

During early boot or with keep_bootcon, a non-panic emergency_restart()
(such as SysRq-b) or __crash_kexec() before machine_crash_shutdown() can
invoke con->write_atomic() concurrently with another CPU writing to an
earlycon on the same UART, corrupting crash output or wedging the UART.
For a CON_NBCON | CON_BOOT console when panic_on_this_cpu() is false,
nbcon_context_try_acquire() also selects printk_shared_pbufs without
holding console_lock.

[Severity: Medium]
When panic_timeout > 0, does placing the only panic-reboot unsafe flush
inside emergency_restart() flush netconsole too late for packets to leave
the NIC before hardware reset?

In vpanic(), console_flush_on_panic() skips CON_NBCON_ATOMIC_UNSAFE
consoles, so with panic=3DN configured, netconsole stays unflushed through
the entire panic_timeout mdelay() loop and only queues packets via
netpoll_start_xmit() immediately before machine_emergency_restart().
Because netpoll_start_xmit() returns once the skb is submitted to the TX
ring without waiting for wire transmission, the reset can drop the panic
messages, regressing relative to legacy netconsole.

Calling nbcon_atomic_flush_unsafe(PR_FLUSH_REASON_RESTART) in vpanic()
before the panic_timeout > 0 delay loop (while keeping this call in
emergency_restart() for panic_timeout < 0 and non-panic callers) would
preserve the drain window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213041727.5518=
97-1-john.ogness@linutronix.de?part=3D7

