Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6833A606A31A
	for <kexec@archiver.kernel.org>; Sat, 26 Dec 2026 19:35:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Uapc83hq;
	dkim=pass (2048-bit key, unprotected) header.d=atomlin.com header.i=@atomlin.com header.a=rsa-sha256 header.s=purelymail1 header.b=EvaggwOY;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=Q8KV68Rb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=puXqy3X3PAKtlqiz1zn/kUXz5zJ8tqupkTHv3S1DMf8=; b=Uapc83hqegrGj1LvmnIFXc3tJj
	AWTSutCS3DAQBOqyUU4sR5JEgCTB7X6zvTdUCcAEpkfC6d3ck/+RRceYHcUuNQLhDBK3nsqk3aKaa
	xfiboM9fR/eaeVE9ubuPSl1FmqvLnLFnlvesM1EplN3eBkvZp9q8K6wDK8vC0QHjyUZ2YpPMJKUKn
	Dwh3wTkDyqbpn7gIO4/DdP67ZzzRDQrnjlFz0OXaPzERE7TM6RrCaaAHSJsW3vJsPOUsIRfXEi2db
	ZTohVbX4t1nIgJhUIkKWBY+dyIyB4z+zgFE5KrPjOg6BeKj/U43roCQORHFKx+gvYSHiWbtV3iNHZ
	3jehh8CQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhXY6-000000008QF-0y1L;
	Sat, 26 Dec 2026 19:35:26 +0000
Received: from sendmail.purelymail.com ([34.202.193.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhXY2-000000008PX-481q
	for kexec@lists.infradead.org;
	Sat, 26 Dec 2026 19:35:24 +0000
DKIM-Signature: a=rsa-sha256; b=EvaggwOYSLiiTe6azZZQjFHlwoxqTG2bWVemoVz72EG8m/JVPR4Cq97OfJShHw94egUb/5gaywTDxrkyzps6AJSixTqUtY6p7nI8LtaxttvRHDLU2aYE2lIEH9CcU4l1kfxKrMAGxFWG2lD4ZyynrEa4c6OSZAVgy9hi8L40cOanTEr0QSYWkkJ3Ny5K07+HUtkT0l13PCyDCFrItJQ44EAwKDtT4JY5OpQ74jOg2JY0grrQhGbQy4wHL/DnDwxMe4H293d7cQ8ublFaakZbYg3J/bECvDkrqIJiWQsX0i6LX/wicLMuF7gnItKi93OoUyQwp9CWOCRgXaG4dtX9Vw==; s=purelymail1; d=atomlin.com; v=1; bh=8uD2LQEp9zzuFnkSsFc4LqDD8lHpqlTt+rMGvFus65s=; h=Received:Date:From:To:Subject:Message-ID;
DKIM-Signature: a=rsa-sha256; b=Q8KV68RbmCDYBSC1ovAZPI0OmBKihVOh0jpx4eA2mTnNWgmDrqSE8Z3W/OAfStpAQmwPAEmyoTQAowmZj1XID2gmZ9tboxtQETjUG/1dvvR48QWEM01UeIL86ZI+Nkz6Mx0o3ZvjmQui3BIZ1JAs94Lw6/nFkwXrplgm6WVpDhxKtk1Jx+Uogq3PZE0W8d5TIdiy/0BBQ35GDe2vsQzjJcmAql4lHTYAuRCoBd6dreD5yId5IZRGS98MzjvijuIv+O8lat2l28KOiHdlxSy2tbwjw80fJBU3GTVipdTBTcILChAFpbCJzJLATO+cqVBO7BO6n7GSGM3pPlhRdF947g==; s=purelymail1; d=purelymail.com; v=1; bh=8uD2LQEp9zzuFnkSsFc4LqDD8lHpqlTt+rMGvFus65s=; h=Feedback-ID:Received:Date:From:To:Subject:Message-ID;
Feedback-ID: 1802931:67223:null:purelymail
X-Pm-Original-To: kexec@lists.infradead.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 907140482;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Sat, 26 Dec 2026 19:33:52 +0000 (UTC)
Date: Sat, 26 Dec 2026 14:33:51 -0500
From: Aaron Tomlin <atomlin@atomlin.com>
To: Petr Mladek <pmladek@suse.com>
Cc: john.ogness@linutronix.de, rostedt@goodmis.org, 
	senozhatsky@chromium.org, mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, 
	vincent.guittot@linaro.org, dietmar.eggemann@arm.com, bsegall@google.com, mgorman@suse.de, 
	vschneid@redhat.com, kprateek.nayak@amd.com, akpm@linux-foundation.org, 
	baoquan.he@linux.dev, rppt@kernel.org, pasha.tatashin@soleen.com, pratyush@kernel.org, 
	ruirui.yang@linux.dev, david@kernel.org, ljs@kernel.org, liam@infradead.org, 
	vbabka@kernel.org, surenb@google.com, mhocko@suse.com, kees@kernel.org, 
	anna-maria@linutronix.de, frederic@kernel.org, tglx@kernel.org, mhiramat@kernel.org, 
	mathieu.desnoyers@efficios.com, brendan.jackman@linux.dev, hannes@cmpxchg.org, ziy@nvidia.com, 
	bigeasy@linutronix.de, clrkwllms@kernel.org, linux-kernel@vger.kernel.org, 
	kexec@lists.infradead.org, linux-mm@kvack.org, linux-trace-kernel@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev
Subject: Re: [RFC PATCH v2 1/5] panic, sys_info: Fix duplicate and dropped
 all-CPU backtraces in panic
Message-ID: <tbc7bk2ic2tnwhlfd6zflinsgbz7zwldbzc62nwdggmxlk7lpj@75mov456rm2b>
References: <20261103024453.922373-1-atomlin@atomlin.com>
 <20261103024453.922373-2-atomlin@atomlin.com>
 <avshouTNBIeM5qtP@pathway.suse.cz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <avshouTNBIeM5qtP@pathway.suse.cz>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_113523_133529_F6540789 
X-CRM114-Status: GOOD (  28.08  )
X-Spam-Score: -2.1 (--)
X-BeenThere: kexec@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <kexec.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/kexec/>
List-Post: <mailto:kexec@lists.infradead.org>
List-Help: <mailto:kexec-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kexec>,
 <mailto:kexec-request@lists.infradead.org?subject=subscribe>
Sender: "kexec" <kexec-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 16, 2026 at 04:30:42PM +0100, Petr Mladek wrote:
> On Mon 2026-11-02 21:44:49, Aaron Tomlin wrote:
> > When sys_info() was factored out of kernel/panic.c by
> > commit b76e89e50fc3 ("panic: generalize panic_print's function to show
> > sys info"), __sys_info() gained an unconditional call to
> > trigger_all_cpu_backtrace() when SYS_INFO_ALL_BT is set, while
> > panic_other_cpus_shutdown() retained its own call to
> > panic_trigger_all_cpu_backtrace().
> > 
> > This causes two problems during a kernel panic:
> > 
> >     1.  vpanic() invokes panic_trigger_all_cpu_backtrace() inside
> >         panic_other_cpus_shutdown() before stopping secondary CPUs, and
> >         then invokes trigger_all_cpu_backtrace() a second time inside
> >         sys_info(panic_print) after secondary CPUs have already been
> >         shut down, stalling for up to 10 seconds waiting for offline
> >         CPUs to respond to NMIs. Furthermore, if SYS_INFO_ALL_BT is
> >         configured via the kernel.kernel_sys_info sysctl rather than
> >         panic_print, panic_other_cpus_shutdown() misses it prior to CPU
> >         shutdown.
> > 
> >     2.  If sys_info(SYS_INFO_ALL_BT) is invoked on the panicking CPU
> >         prior to panic_other_cpus_shutdown(), calling
> >         trigger_all_cpu_backtrace() directly bypasses
> >         panic_trigger_all_cpu_backtrace() and leaves
> >         panic_triggering_all_cpu_backtrace unset. Because panic_cpu is
> >         already active, vprintk_emit() silently drops all NMI backtrace
> >         messages originating from non-panic CPUs.
> > 
> > Export panic_trigger_all_cpu_backtrace() with a panic_on_this_cpu() and
> > one-shot guard so all-CPU backtraces are only emitted once before
> > secondary CPUs are stopped, consult sys_info_get_mask(panic_print) in
> > panic_other_cpus_shutdown(), record prior Oops stack dumps in
> > panic_try_start(), and route SYS_INFO_ALL_BT in __sys_info()
> > through panic_trigger_all_cpu_backtrace() on the panicking CPU.
> > 
> > --- a/kernel/panic.c
> > +++ b/kernel/panic.c
> > @@ -451,13 +452,21 @@ bool panic_try_start(void)
> >  	old_cpu = PANIC_CPU_INVALID;
> >  	this_cpu = raw_smp_processor_id();
> >  
> > -	return atomic_try_cmpxchg(&panic_cpu, &old_cpu, this_cpu);
> > +	if (!atomic_try_cmpxchg(&panic_cpu, &old_cpu, this_cpu))
> > +		return false;
> > +
> > +	if (atomic_read(&panic_redirect_cpu) == PANIC_CPU_INVALID &&
> > +	    (test_taint(TAINT_DIE) || oops_in_progress))
> > +		panic_this_cpu_backtrace_printed = true;
> 
> This would be pretty hard to maintain. The complexity of the check
> shows how many code paths affect the decision. I can't imagine how
> to synchonize all the pieces this way.
> 
> We need another approach. I remember that I have already proposed
> something some time ago.
> 
> The idea was to enhance sys_info() API to remember what has already
> been printed. trigger_all_cpu_backtrace() and frieds should
> not longer be called directly. They should be called only via
> sys_info() API.
> 
> See https://lore.kernel.org/all/aj5tFiwhRqPkAkqU@pathway.suse.cz/
> for more details.
> 
> I think that this would be a better way to go.
> What do you think, please?
> 
Hi Petr,

Apologies for the late response.

I agree. The state-tracking approach is much cleaner and replaces
panic_this_cpu_backtrace_printed, panic_all_cpu_backtrace_printed, the
panic_try_start() check, and panic_sys_info_dumped in patch 5/5 [1].

I would add the following:

    - Track already-dumped CPUs in a cpumask alongside sys_info_done_mask
      and handle SYS_INFO_ALL_BT inside lib/sys_info.c (excluding dumped
      CPUs and toggling panic_triggering_all_cpu_backtrace on the panicking
      CPU), removing direct all-CPU backtrace calls from panic,
      oops_enter(), and the watchdogs

    - In panic_other_cpus_shutdown(), consult the effective mask (including
      kernel_si_mask) before calling sys_info(SYS_INFO_ALL_BT), then
      unconditionally call sys_info_done(SYS_INFO_ALL_BT) before stopping
      secondary CPUs

    - Use atomic bitops for sys_info_done_mask, ignore sys_info_reset() once
      panic_in_progress(), and only reset in oops_exit() for non-fatal
      Oopses

Does that match what you had in mind? Would you prefer this rework as a
standalone prerequisite series, or at the front of v3?

[1]: https://lore.kernel.org/all/20261103024453.922373-6-atomlin@atomlin.com/

Kind regards,
-- 
Aaron Tomlin

