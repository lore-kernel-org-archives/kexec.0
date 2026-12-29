Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23040606A683
	for <kexec@archiver.kernel.org>; Tue, 29 Dec 2026 01:30:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vZE0IRUc;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FCnsBlJz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4fh7bIWlyfUo/KK6Iq7yApQSkaAEJAvleIRSnEoiaVc=; b=vZE0IRUcgxLqDo
	UWRT8YewXx8nbqzRyLTvEt56FUAoLckzsnMsL2BC6nohUcgZdhhBlvcyF8jidg5ORHmR5auEBBccD
	J4kOsTM+JbnliQCbpfAY7kbZs+pSIx7+WdWpc9AZsfqf1ZKWXihkuLraNEPJajnB/syAV75siPiZ5
	M5djbabt2ODXon0QZ1EJ2KChf2Gzk5daH88EQlMekUBsMg9fGDZZC6/WmGq8rgxyMhc9lEI9rT7Kq
	17d8U8B9j77o0XsgmDnCKfpVGcFoQRiB5jHypLql99w7j+dSRPtb1oZj1kI/C8LhNLnyh96kaIw8M
	65+Md04XLHO19cpOfHgg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiM30-00000003FsS-3ezI;
	Tue, 29 Dec 2026 01:30:42 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiM2z-00000003Fr8-30JZ
	for kexec@lists.infradead.org;
	Tue, 29 Dec 2026 01:30:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 76DF1404E4;
	Tue, 29 Dec 2026 01:30:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55D461F000E4;
	Tue, 29 Dec 2026 01:30:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798507841;
	bh=4fh7bIWlyfUo/KK6Iq7yApQSkaAEJAvleIRSnEoiaVc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FCnsBlJz9aknFmPuMNJfTP4nuw69/6mIbZD9scUl/MwPJ8hYA7npQTakBGQk+WARO
	 nUyKfYBTq5x8yu1c1GwN4DKRV8DAIk0lhFh82K7iTgZvbmbfHbf4kH8WNZAyGLe4R+
	 SxwSpZdDCA7S0BPjydDrLfWGqIgoMSo/yMGhz2T3Zz+/qWrq+97UGc2ra0SetsmPos
	 9VtBIJpfVyWU4oxrAP6VhADOgHUbk566CWd9yua509GWdRB5YxDPrssbJu/RLhmDzG
	 5aSd204uiQSU0YQ2ArWY9IJKBRdoLO5oc5iaiSUK5XyYHsnMSHETB7eT9MaafQfNtk
	 bZQjj+f6aQDrg==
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
Subject: [PATCH v3 05/19] x86/smp: Add helpers to inhibit deferred mwait_play_dead() WBINVD
Date: Mon, 28 Dec 2026 20:30:05 -0500
Message-ID: <20261229013019.4014719-6-tatashin@kernel.org>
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

Global cache flushers serialize against deferred WBINVD by taking
mwait_dead_rwsem for read, which requires sleeping context. Atomic and
reclaim callers, such as KVM on CPUs without WBINVD exiting, must send
direct IPIs instead and therefore need a guarantee that no offline CPU
is sitting in MWAIT with unflushed dirty caches.

Add helpers to check whether deferral is active, inhibit it by flushing
all dirty offline CPUs under mwait_dead_rwsem before incrementing a
reference count, and re-enable it afterward. Re-enabling drops the count
locklessly so teardown paths cannot invert against mwait_dead_rwsem,
and offline transitions fall back to an immediate WBINVD whenever the
inhibit count is non-zero.

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 arch/x86/include/asm/smp.h |  6 +++++
 arch/x86/kernel/smpboot.c  | 55 +++++++++++++++++++++++++++++++++++++-
 2 files changed, 60 insertions(+), 1 deletion(-)

diff --git a/arch/x86/include/asm/smp.h b/arch/x86/include/asm/smp.h
index 316224db2348..c25c4560ed13 100644
--- a/arch/x86/include/asm/smp.h
+++ b/arch/x86/include/asm/smp.h
@@ -182,6 +182,9 @@ static inline void __noreturn mwait_play_dead(unsigned int eax_hint) { BUG(); }
 void smp_mwait_wbinvd_init(void);
 void smp_call_with_mwait_wbinvd(const struct cpumask *mask,
 				void (*func)(void *), void *info);
+bool smp_mwait_wbinvd_active(void);
+void smp_mwait_wbinvd_disable(void);
+void smp_mwait_wbinvd_enable(void);
 #else
 static inline void smp_mwait_wbinvd_init(void) { }
 #define smp_call_with_mwait_wbinvd(mask, func, info) do {	\
@@ -190,6 +193,9 @@ static inline void smp_mwait_wbinvd_init(void) { }
 	on_each_cpu_mask(__m ? __m : cpu_online_mask,		\
 			 (func), (info), 1);			\
 } while (0)
+static inline bool smp_mwait_wbinvd_active(void) { return false; }
+static inline void smp_mwait_wbinvd_disable(void) { }
+static inline void smp_mwait_wbinvd_enable(void) { }
 #endif
 
 #ifdef CONFIG_DEBUG_NMI_SELFTEST
diff --git a/arch/x86/kernel/smpboot.c b/arch/x86/kernel/smpboot.c
index 41f8b79ad150..aff74511d019 100644
--- a/arch/x86/kernel/smpboot.c
+++ b/arch/x86/kernel/smpboot.c
@@ -62,6 +62,7 @@
 #include <linux/atomic.h>
 #include <linux/delay.h>
 #include <linux/ktime.h>
+#include <linux/kvm_types.h>
 #include <linux/jump_label.h>
 #include <linux/mc146818rtc.h>
 #include <linux/acpi.h>
@@ -145,6 +146,7 @@ static DEFINE_STATIC_KEY_FALSE(mwait_wbinvd_supported);
  */
 static DEFINE_PER_CPU(bool, mwait_dead_stuck);
 static DECLARE_RWSEM(mwait_dead_rwsem);
+static atomic_t mwait_wbinvd_inhibit;
 #endif
 
 /* Maximum number of SMT threads on any online core */
@@ -1521,6 +1523,15 @@ static int mwait_dead_wait_wbinvd(const struct cpumask *mask)
 	return ret;
 }
 
+static int __smp_wbinvd_mwait_play_dead(const struct cpumask *mask)
+{
+	if (!mask)
+		mask = cpu_present_mask;
+	if (!mwait_dead_kick_wbinvd(mask))
+		return 0;
+	return mwait_dead_wait_wbinvd(mask);
+}
+
 void smp_call_with_mwait_wbinvd(const struct cpumask *mask,
 				void (*func)(void *), void *info)
 {
@@ -1548,6 +1559,48 @@ void smp_call_with_mwait_wbinvd(const struct cpumask *mask,
 		up_read(&mwait_dead_rwsem);
 }
 
+/* True if deferred WBINVD was enabled at boot, even while inhibited. */
+bool smp_mwait_wbinvd_active(void)
+{
+	return static_branch_unlikely(&mwait_wbinvd_supported);
+}
+EXPORT_SYMBOL_FOR_KVM(smp_mwait_wbinvd_active);
+
+/*
+ * May sleep (takes mwait_dead_rwsem inside cpu_hotplug_lock and outside
+ * sparse_irq_lock). Pair 1:1 with smp_mwait_wbinvd_enable().
+ */
+void smp_mwait_wbinvd_disable(void)
+{
+	might_sleep();
+	if (atomic_inc_not_zero(&mwait_wbinvd_inhibit))
+		return;
+	down_write(&mwait_dead_rwsem);
+	/*
+	 * Ignore -ETIMEDOUT (already logged) and still increment below:
+	 * callers are infallible and future offlines must flush immediately.
+	 * Pairs with smp_mb__before_atomic() in smp_mwait_wbinvd_enable().
+	 */
+	if (!atomic_read_acquire(&mwait_wbinvd_inhibit) &&
+	    static_branch_unlikely(&mwait_wbinvd_supported))
+		__smp_wbinvd_mwait_play_dead(NULL);
+	/*
+	 * Publish after flushing so concurrent disable() callers cannot take
+	 * the atomic_inc_not_zero() fast path before DEFER CPUs finish.
+	 */
+	atomic_inc_return_release(&mwait_wbinvd_inhibit);
+	up_write(&mwait_dead_rwsem);
+}
+EXPORT_SYMBOL_FOR_KVM(smp_mwait_wbinvd_disable);
+
+void smp_mwait_wbinvd_enable(void)
+{
+	/* Lockless so teardown paths cannot invert against mwait_dead_rwsem. */
+	smp_mb__before_atomic();
+	atomic_dec(&mwait_wbinvd_inhibit);
+}
+EXPORT_SYMBOL_FOR_KVM(smp_mwait_wbinvd_enable);
+
 bool arch_cpuhp_offline_lock(unsigned int cpu)
 {
 	struct mwait_cpu_dead *md = per_cpu_ptr(&mwait_cpu_dead, cpu);
@@ -1555,7 +1608,7 @@ bool arch_cpuhp_offline_lock(unsigned int cpu)
 	if (!static_branch_unlikely(&mwait_wbinvd_supported))
 		return false;
 	down_write(&mwait_dead_rwsem);
-	if (cpuhp_tasks_frozen ||
+	if (cpuhp_tasks_frozen || atomic_read_acquire(&mwait_wbinvd_inhibit) ||
 	    READ_ONCE(per_cpu(cache_state_incoherent, cpu))) {
 		up_write(&mwait_dead_rwsem);
 		return false;
-- 
2.98.0.rc2.307.g244b56dba8-goog


