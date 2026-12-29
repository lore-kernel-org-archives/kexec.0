Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D7FD606A68A
	for <kexec@archiver.kernel.org>; Tue, 29 Dec 2026 01:30:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Nezgzpht;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a9rPYtEh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=88ta9qPogMPVY6qcJFA/Fi7taPIHy89/Cdl/cqs6Xf4=; b=Nezgzphta8g+gq
	3ArrPU6bLmaxvIXpFXN+m9wjj4SfWa3On7aYXbT563egdHoYkQfqHH5utij27acTGfoxXBTq6chyt
	xh7AGU87cirZva/shQ79DnYJOUnpGlTjNY4gOYi0s51L9dhSgbOUaxQAObkdQFNdjnHFwlHfdKd5M
	h2RLS85ettJjBe7zto+o+fG6xWvhHKzWwOAKkAA/4hFEbQ6mT4s/BhxNf2LHNWeoiXw5nUi55sSln
	qjcKDzyfsjUA99TfszLzhRIuhjEfauzgmFChmJ/QMufTEixPvY+c809m4AwLYOs849yqCVzL42HdN
	UD4tp3hGJefcChSEpbGw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiM37-00000003Fy5-0Rpa;
	Tue, 29 Dec 2026 01:30:49 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiM36-00000003Fwr-0ueH
	for kexec@lists.infradead.org;
	Tue, 29 Dec 2026 01:30:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F1AAE43EA7;
	Tue, 29 Dec 2026 01:30:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCDA11F000D9;
	Tue, 29 Dec 2026 01:30:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798507847;
	bh=88ta9qPogMPVY6qcJFA/Fi7taPIHy89/Cdl/cqs6Xf4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=a9rPYtEh1tEgyS5oDu8a7lTHufXWzYGz3wh2ZOu4VFt8I2ZaXyFxytiPLYb2Warlh
	 i1xmEWVnCTVjjLSEjhY5dDT/em5exn8z2VW0y4rf9tw4cIQRURULlszpao032hf3IR
	 SJHow4kYRMijA6MCKDIxSSXr3Fbw+PdjXRElUhDVNBB4wbYCVxBTB0xejq1RvNsmlT
	 4DJ6a8hD9qCJV1yzJdBvWPhFZ0J9tr+ZldEnRT8rVaejAo8jLg2BnzSRyhzRLX65r5
	 qso/Rpxys1IeXarVCVRGJvo2eitKSbZkuMIOKk49fclb+syiXTQR7/NnGuGsYGmDBP
	 6wBh4IWfJuTFA==
From: Pasha Tatashin <tatashin@kernel.org>
To: akpm@linux-foundation.org,
	artem.bityutskiy@linux.intel.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	david@kernel.org,
	dmatlack@google.com,
	graf@amazon.com,
	juri.lelli@redhat.com,
	kexec@lists.infradead.org,
	liveupdate@lists.linux.dev,
	luto@kernel.org,
	mingo@redhat.com,
	pbonzini@redhat.com,
	peterz@infradead.org,
	pratyush@kernel.org,
	rafael@kernel.org,
	seanjc@google.com,
	ssengar@linux.microsoft.com,
	tglx@kernel.org,
	tim.c.chen@linux.intel.com,
	tony.luck@intel.com,
	vincent.guittot@linaro.org,
	vinicius.gomes@intel.com,
	x86@kernel.org
Cc: bsegall@google.com,
	dietmar.eggemann@arm.com,
	eddie.dong@intel.com,
	hpa@zytor.com,
	kprateek.nayak@amd.com,
	kvm@vger.kernel.org,
	lenb@kernel.org,
	liam@infradead.org,
	linux-acpi@vger.kernel.org,
	linux-edac@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-pm@vger.kernel.org,
	mgorman@suse.de,
	mhocko@suse.com,
	mtosatti@redhat.com,
	riel@surriel.com,
	rostedt@goodmis.org,
	rppt@kernel.org,
	sheng@linux.intel.com,
	vbabka@kernel.org,
	vschneid@redhat.com
Subject: [PATCH v3 07/19] x86/smp: Handle deferred WBINVD during kexec wakeup
Date: Mon, 28 Dec 2026 20:30:07 -0500
Message-ID: <20261229013019.4014719-8-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261229013019.4014719-1-tatashin@kernel.org>
References: <20261229013019.4014719-1-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

During kexec shutdown, smp_kick_mwait_play_dead() wakes offline CPUs
parked in MWAIT so they halt before the new kernel overwrites memory.
Currently it checks only for CPUs waiting with clean caches and waits
for each one sequentially, which skips CPUs with deferred WBINVD and
serializes wakeups across hundreds of offline cores.

Idle deferred CPUs hold only coherent caches because incoherent CPUs
never defer, so they can halt directly without running WBINVD, matching
the online CPUs stopped in stop_this_cpu(). However, calling the wakeup
before stopping the other online CPUs would let a concurrent flush
caller observe the halt transition and proceed assuming a deferred CPU
flushed while kexec is still waiting on another offline CPU. Move the
wakeup in native_stop_other_cpus() after the other online CPUs have
stopped so no flush caller remains active and kexec avoids forcing an
unnecessary WBINVD on every offline core.

Signal both waiting and deferred CPUs up front in a first pass, then
wait for them to halt in parallel. Extend the wait to a single shared
timeout across non-stuck deferred CPUs in case an on-demand WBINVD
started earlier is still in flight, and touch the NMI watchdog
periodically while spinning with interrupts disabled.

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 arch/x86/kernel/smp.c     | 13 +++++++---
 arch/x86/kernel/smpboot.c | 54 +++++++++++++++++++++++++++++++--------
 2 files changed, 53 insertions(+), 14 deletions(-)

diff --git a/arch/x86/kernel/smp.c b/arch/x86/kernel/smp.c
index 985103cab16c..90cfda77cfe7 100644
--- a/arch/x86/kernel/smp.c
+++ b/arch/x86/kernel/smp.c
@@ -161,10 +161,6 @@ static void native_stop_other_cpus(int wait)
 	if (!atomic_try_cmpxchg(&stopping_cpu, &old_cpu, this_cpu))
 		return;
 
-	/* For kexec, ensure that offline CPUs are out of MWAIT and in HLT */
-	if (kexec_in_progress)
-		smp_kick_mwait_play_dead();
-
 	/*
 	 * 1) Send an IPI on the reboot vector to all other CPUs.
 	 *
@@ -230,6 +226,15 @@ static void native_stop_other_cpus(int wait)
 			udelay(1);
 	}
 
+	/*
+	 * For kexec, ensure offline CPUs are out of MWAIT and in HLT. Run
+	 * after stopping other online CPUs so a concurrent flush caller
+	 * cannot observe the HLT transition and proceed assuming an offline
+	 * CPU with deferred WBINVD flushed its caches.
+	 */
+	if (kexec_in_progress)
+		smp_kick_mwait_play_dead();
+
 	local_irq_save(flags);
 	disable_local_APIC();
 	mcheck_cpu_clear(this_cpu_ptr(&cpu_info));
diff --git a/arch/x86/kernel/smpboot.c b/arch/x86/kernel/smpboot.c
index c78eee9cc8b6..e93a967f42c7 100644
--- a/arch/x86/kernel/smpboot.c
+++ b/arch/x86/kernel/smpboot.c
@@ -139,6 +139,9 @@ static DEFINE_PER_CPU_ALIGNED(struct mwait_cpu_dead, mwait_cpu_dead);
 #define MWAIT_DEAD_TIMEOUT_US		(30 * USEC_PER_SEC)
 /* Coarse post-timeout poll; avoids hrtimer churn if an AP stays wedged. */
 #define MWAIT_DEAD_STUCK_POLL_MS	20
+/* Per-CPU poll step and wait budget while kicking MWAIT CPUs on kexec. */
+#define MWAIT_DEAD_KEXEC_POLL_US	5
+#define MWAIT_DEAD_KEXEC_WAIT_US	(5 * USEC_PER_MSEC)
 
 static DEFINE_STATIC_KEY_FALSE(mwait_wbinvd_supported);
 /*
@@ -1834,24 +1837,55 @@ noinstr void __noreturn mwait_play_dead(unsigned int eax_hint)
 void smp_kick_mwait_play_dead(void)
 {
 	u32 newstate = CPUDEAD_MWAIT_KEXEC_HLT;
+	unsigned int cpu, st, waited_us = 0;
 	struct mwait_cpu_dead *md;
-	unsigned int cpu, i;
 
 	for_each_cpu_andnot(cpu, cpu_present_mask, cpu_online_mask) {
 		md = per_cpu_ptr(&mwait_cpu_dead, cpu);
+		/*
+		 * Order after the AP's release store so KEXEC_HLT cannot
+		 * precede and be clobbered by its md->control = WAIT store.
+		 */
+		st = smp_load_acquire(&md->status);
+		if (st == CPUDEAD_MWAIT_WAIT || st == CPUDEAD_MWAIT_DEFER)
+			WRITE_ONCE(md->control, newstate);
+	}
 
-		/* Does it sit in mwait_play_dead() ? */
-		if (READ_ONCE(md->status) != CPUDEAD_MWAIT_WAIT)
-			continue;
+	for_each_cpu_andnot(cpu, cpu_present_mask, cpu_online_mask) {
+		unsigned int limit_us = waited_us + MWAIT_DEAD_KEXEC_WAIT_US;
 
-		/* Wait up to 5ms */
-		for (i = 0; READ_ONCE(md->status) != newstate && i < 1000; i++) {
-			/* Bring it out of mwait */
-			WRITE_ONCE(md->control, newstate);
-			udelay(5);
+		md = per_cpu_ptr(&mwait_cpu_dead, cpu);
+		for (;;) {
+			/* Same ordering as above before re-writing control. */
+			st = smp_load_acquire(&md->status);
+			if (st != CPUDEAD_MWAIT_WAIT && st != CPUDEAD_MWAIT_DEFER)
+				break;
+			/*
+			 * Catch an AP that published status after the first
+			 * pass without re-dirtying md while it flushes.
+			 */
+			if (READ_ONCE(md->control) != newstate)
+				WRITE_ONCE(md->control, newstate);
+			/*
+			 * Share one timeout across non-stuck deferred CPUs so
+			 * an in-flight WBINVD can finish without waiting that
+			 * full timeout on CPUs already marked stuck.
+			 */
+			if (st == CPUDEAD_MWAIT_DEFER &&
+			    !READ_ONCE(per_cpu(mwait_dead_stuck, cpu))) {
+				limit_us = max_t(unsigned int, limit_us,
+						 MWAIT_DEAD_TIMEOUT_US);
+			}
+			if (waited_us >= limit_us)
+				break;
+			/* syscore_shutdown() already ran, so avoid ktime. */
+			udelay(MWAIT_DEAD_KEXEC_POLL_US);
+			waited_us += MWAIT_DEAD_KEXEC_POLL_US;
+			if (!(waited_us % USEC_PER_MSEC))
+				touch_nmi_watchdog();
 		}
 
-		if (READ_ONCE(md->status) != newstate)
+		if (st == CPUDEAD_MWAIT_WAIT || st == CPUDEAD_MWAIT_DEFER)
 			pr_err_once("CPU%u is stuck in mwait_play_dead()\n", cpu);
 	}
 }
-- 
2.98.0.rc2.307.g244b56dba8-goog


