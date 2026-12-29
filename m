Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1489606A6A3
	for <kexec@archiver.kernel.org>; Tue, 29 Dec 2026 01:30:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JdXmYm7E;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nIJuDtEL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3PKMIJ8kjowI6hS6/yMjiNOXFu8pVNJgY1zWagK96Mw=; b=JdXmYm7Ezm4OIK
	A4MN592Y2cI8PdzoAvpVjoUZobjgq+bnM2bOeDmI4p5z/hxFnyJIEfEikKmTivj9P5hf+BoO8487D
	wMW5MUp2l31G9zYMEZUhBJ4HD2kSvDiIrUi0tmnlEvqiWpusD9oGqjuJ3rRCqds5Hb+oM5d+eEgiL
	wLipO0tj3Fn9avqzDlHXEycr5GCtI3YEL675ufVWS9SqPz8XYNHljxClKlW++IBttL969F9L+gqDf
	pkTInINbllKBiEgDp7NlPH5VT4Ho3PW3GPtb5lKyUX1JEMsnhYs+bIvipxtgj62bVpZuGvNS6l5ga
	46b561jQNPk2+fdRlOog==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiM2o-00000003Fil-1zho;
	Tue, 29 Dec 2026 01:30:30 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiM2m-00000003Fi8-4AWB
	for kexec@lists.infradead.org;
	Tue, 29 Dec 2026 01:30:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 72A6E43C84;
	Tue, 29 Dec 2026 01:30:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B6CE1F000D9;
	Tue, 29 Dec 2026 01:30:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798507828;
	bh=3PKMIJ8kjowI6hS6/yMjiNOXFu8pVNJgY1zWagK96Mw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nIJuDtELUIeO89HesyD3LKay+f8V38xrHtJ3FamWIEeGsUItgpQGV2AjpxFUGscRr
	 cfRaTVotyqyiWOr7fhHYu063w/j+wtay4TFgLJAPY74nTTHPoiy4vTf+TApVyCGZ4L
	 gBJoOxZ5QePgoV4CQV+nm/m75rpNMa2AGaYH83jAqpEwB5rTPZ+LMGsdlV5tNNDH/0
	 OtAIRH14ySSTPjGjTRE7t+CMFd2ZJXN/WQijzgWxOijS4YXHNDMkpqvaj/aWQkq2nK
	 vpOu1HC8qE07R5Q/JcQ5pDNDP14fThV07c+uxUuWbkF/nPHUETkjVFqE+JSPJgo5jl
	 qUygLod1J8xHA==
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
Subject: [PATCH v3 01/19] x86/smp: Keep mwait_play_dead() and hlt_play_dead() uninstrumented
Date: Mon, 28 Dec 2026 20:30:01 -0500
Message-ID: <20261229013019.4014719-2-tatashin@kernel.org>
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

After an offline CPU reports itself dead and disables interrupts,
mwait_play_dead() and hlt_play_dead() execute WBINVD so no dirty cache
lines remain while the CPU is parked or powered down. Neither function
currently suppresses compiler instrumentation, leaving sanitizers and
coverage tracking active across the post-WBINVD loops. Out-of-line
checks or counter updates can write to the stack or global memory after
the flush, dirtying cache lines that the MWAIT loop's mailbox flush does
not cover. The upcoming on-demand WBINVD path depends on keeping that
same post-flush region clean whenever a parked CPU wakes to flush and
returns to sleep.

Adding noinstr to both functions is not enough by itself. First, their
per-CPU lookups use preempt-checked helpers that call into instrumented
code under CONFIG_DEBUG_PREEMPT, violating the no-instrumentation
boundary even though interrupts are already off. Second, under
CONFIG_GCOV_PROFILE_ALL, GCC still emits counter increments for inlined
helpers inside a noinstr function, dirtying global memory immediately
after WBINVD. Because those updates are inline writes rather than
function calls, objtool does not catch them.

Mark both functions noinstr, switch their per-CPU accesses to the raw
variants, and disable GCOV profiling for smpboot.o to keep the dead-CPU
wait loops free of instrumentation. Although this closes a pre-existing
gap, it only affects instrumented builds or active probing of these
functions, so there is no need to backport it to stable.

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 arch/x86/kernel/Makefile  | 2 ++
 arch/x86/kernel/smpboot.c | 8 ++++----
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/arch/x86/kernel/Makefile b/arch/x86/kernel/Makefile
index 702536938433..4d109e9a4de3 100644
--- a/arch/x86/kernel/Makefile
+++ b/arch/x86/kernel/Makefile
@@ -31,6 +31,8 @@ KASAN_SANITIZE_paravirt.o				:= n
 KCSAN_SANITIZE := n
 KMSAN_SANITIZE_head$(BITS).o				:= n
 KMSAN_SANITIZE_nmi.o					:= n
+# GCC still emits gcov updates for always-inline helpers inside noinstr code.
+GCOV_PROFILE_smpboot.o					:= n
 
 # If instrumentation of the following files is enabled, boot hangs during
 # first second.
diff --git a/arch/x86/kernel/smpboot.c b/arch/x86/kernel/smpboot.c
index dcbaf3f27862..e42319a1a5e1 100644
--- a/arch/x86/kernel/smpboot.c
+++ b/arch/x86/kernel/smpboot.c
@@ -1416,9 +1416,9 @@ void play_dead_common(void)
  * We need to flush the caches before going to sleep, lest we have
  * dirty data in our caches when we come back up.
  */
-void __noreturn mwait_play_dead(unsigned int eax_hint)
+noinstr void __noreturn mwait_play_dead(unsigned int eax_hint)
 {
-	struct mwait_cpu_dead *md = this_cpu_ptr(&mwait_cpu_dead);
+	struct mwait_cpu_dead *md = raw_cpu_ptr(&mwait_cpu_dead);
 
 	/* Set up state for the kexec() hack below */
 	md->status = CPUDEAD_MWAIT_WAIT;
@@ -1490,9 +1490,9 @@ void smp_kick_mwait_play_dead(void)
 	}
 }
 
-void __noreturn hlt_play_dead(void)
+noinstr void __noreturn hlt_play_dead(void)
 {
-	if (__this_cpu_read(cpu_info.x86) >= 4)
+	if (raw_cpu_read(cpu_info.x86) >= 4)
 		wbinvd();
 
 	while (1)
-- 
2.98.0.rc2.307.g244b56dba8-goog


