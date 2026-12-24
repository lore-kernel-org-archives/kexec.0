Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4634D606A337
	for <kexec@archiver.kernel.org>; Thu, 24 Dec 2026 12:46:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qUNdwPvn;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=CgdmkDed
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Gohn8exKp7mSqlLGbtPu7z8KBfZACTVyBfAd1gRTRqk=; b=qUNdwPvnLre/NOZ5tbCOvX/p6b
	AjL3Z79Qv3XaNpUs37SpBxnFRf04gH9hRtIc1oFdYFwSCQ9e2/aS121njYHR9qUMhbmGWUuIQuZ3y
	0uc6DPeh/Lw3wlqzg1BwHUkp23nMUAfeBFBOZyKCCctYmiV0xZCWbepZqwLMeEXh9xizA0wBH6dvH
	46kakJQ+Mpeg6//uEm9Dv5uzT9GcDNMotD7PzwvVMA10b+A15IuTwbV5AZmAgokvEAtA8Arw0O/R8
	3dNaCudzdVWCqlo8+xf5/QTtGx13YRJLvi2GXoi8+ApncWL30StYuBdCfLm0eE+UTkcooXebX8CJc
	nWf0ChVg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiCv-0000000F7ir-48O0;
	Thu, 24 Dec 2026 12:46:09 +0000
Received: from pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com ([52.12.53.23])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiCs-0000000F7i1-1PgT;
	Thu, 24 Dec 2026 12:46:08 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1798116366; x=1829652366;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=Gohn8exKp7mSqlLGbtPu7z8KBfZACTVyBfAd1gRTRqk=;
  b=CgdmkDedEQXmwCiOrOANecgrQFr2JzYkJ0/+NjZUxK40Vd3WGGwAQawe
   3LZ9jBrBz9ZT4E0i8rYdRAeQyzBOAlW+D46aZ+ulmglpWNBt1EsPK/3JV
   k2Jsn3JeRM5ZmSWBkseA4vv8gLxA85fp6nbo68/4PxqYAQWMKk1ptq3Ud
   U8pBI3iHvtKXv9qcUi9JfanU1Mk2GLj0cNmgsBUTYndUFwkqKJY+i7cts
   pC/S73qO25I7SwnQEzYAhe940naKuvso0ygypiPqFLSxU4iVRBJF40KlX
   fNRCkoUr/4huFXGnzPQncj7yV4uEkt/fNOWqYbHs57YNE2TfaYHuwEejG
   Q==;
X-CSE-ConnectionGUID: 3ITXTZ40TGiHL88EiHEXWQ==
X-CSE-MsgGUID: ZQbrVOIYQdegsr3g58LZSA==
X-IronPort-AV: E=Sophos;i="6.29,124,1794873600"; 
   d="scan'208";a="37703125"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 12:46:03 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:28677]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.62.218:2525] with esmtp (Farcaster)
 id da8101cd-7355-4f4d-858e-8e9d53513d54; Thu, 24 Dec 2026 12:46:02 +0000 (UTC)
X-Farcaster-Flow-ID: da8101cd-7355-4f4d-858e-8e9d53513d54
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Thu, 24 Dec 2026 12:46:02 +0000
Received: from dev-dsk-ddinoiu-1a-72ab907a.eu-west-1.amazon.com
 (172.19.107.143) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58; Thu, 24 Dec 2026
 12:46:00 +0000
From: Damian Dinoiu <ddinoiu@amazon.de>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>, Andrew Morton
	<akpm@linux-foundation.org>, Baoquan He <baoquan.he@linux.dev>, "Catalin
 Marinas" <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>
CC: David Woodhouse <dwmw@amazon.co.uk>, Evangelos Petrongonas
	<epetron@amazon.de>, <nh-open-source@amazon.com>,
	<liveupdate@lists.linux.dev>, <kexec@lists.infradead.org>,
	<linux-arm-kernel@lists.infradead.org>
Subject: [RFC PATCH 10/13] liveupdate: cpu_preserve: Free the previous kernel's CPU memory
Date: Thu, 24 Dec 2026 12:41:29 +0000
Message-ID: <20261224124132.27270-11-ddinoiu@amazon.de>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261224124132.27270-1-ddinoiu@amazon.de>
References: <20261224124132.27270-1-ddinoiu@amazon.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA003.ant.amazon.com (10.13.139.47) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_044607_130250_F5D2117F 
X-CRM114-Status: GOOD (  24.57  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

After a live update kexec that preserves a CPU, the previous kernel's
page tables, preserved text and data, and FLB record stay reserved for
as long as the next kernel runs. cpu_preserve_early_init() [1] takes a
reference to the incoming FLB with liveupdate_flb_get_incoming() and
never puts it, so the FLB finish, which frees that memory, never runs.

Put the reference at boot, right after the FLB is retrieved. LUO holds
one reference per CPU file, so the FLB finish runs with the last CPU
file. It frees the memory only once no CPU of the previous kernel may
still run from it, that is once cpu_preserved_incoming.mask is empty:
a CPU leaves that mask when its CPU file takes it back. A CPU that does
not stop keeps the memory reserved, and the FLB finish names it.

A CPU that firmware does not report off does not count as stopped: on
arm64, arch_cpu_preserved_wait_dead() returns the error of cpu_kill()
instead of dropping it.

Link: https://lore.kernel.org/all/20260920193650.3373435-16-pasha.tatashin@soleen.com/ [1]
Signed-off-by: Damian Dinoiu <ddinoiu@amazon.de>
---
 arch/arm64/kernel/cpu_preserve.c |  5 ++-
 include/linux/cpu_preserve.h     |  6 ++-
 kernel/liveupdate/cpu_preserve.c | 63 +++++++++++++++++++++++++-------
 3 files changed, 56 insertions(+), 18 deletions(-)

diff --git a/arch/arm64/kernel/cpu_preserve.c b/arch/arm64/kernel/cpu_preserve.c
index db25844e65264..5242646558daf 100644
--- a/arch/arm64/kernel/cpu_preserve.c
+++ b/arch/arm64/kernel/cpu_preserve.c
@@ -368,12 +368,13 @@ void __cpu_preserved_text arch_cpu_preserved_park_finish(int cpu)
 	}
 }
 
-void arch_cpu_preserved_wait_dead(int cpu)
+int arch_cpu_preserved_wait_dead(int cpu)
 {
 	const struct cpu_operations *ops = get_cpu_ops(cpu);
 
 	if (ops && ops->cpu_kill)
-		ops->cpu_kill(cpu);
+		return ops->cpu_kill(cpu);
+	return 0;
 }
 
 /*
diff --git a/include/linux/cpu_preserve.h b/include/linux/cpu_preserve.h
index 4fa29292793d4..2a7298b9f7cb1 100644
--- a/include/linux/cpu_preserve.h
+++ b/include/linux/cpu_preserve.h
@@ -227,8 +227,10 @@ void arch_cpu_preserved_dcache_inval(unsigned long start, unsigned long end);
  * Architecture backend hook to wait for a CPU to be fully stopped.
  *
  * Executed in normal text context during CPU teardown.
+ *
+ * Return: 0 once @cpu is stopped, or a negative error if it may still run.
  */
-void arch_cpu_preserved_wait_dead(int cpu);
+int arch_cpu_preserved_wait_dead(int cpu);
 
 struct page;
 
@@ -423,7 +425,7 @@ static inline void arch_cpu_preserved_dcache_clean(unsigned long start,
 						   unsigned long end) {}
 static inline void arch_cpu_preserved_dcache_inval(unsigned long start,
 						   unsigned long end) {}
-static inline void arch_cpu_preserved_wait_dead(int cpu) {}
+static inline int arch_cpu_preserved_wait_dead(int cpu) { return 0; }
 static inline phys_addr_t cpu_preserved_get_pgd(int cpu) { return 0; }
 static inline int arch_cpu_preserved_setup_buffer(struct page *text_page,
 						  unsigned int text_nr_pages,
diff --git a/kernel/liveupdate/cpu_preserve.c b/kernel/liveupdate/cpu_preserve.c
index 4b661db413fb4..cc6349fdd4417 100644
--- a/kernel/liveupdate/cpu_preserve.c
+++ b/kernel/liveupdate/cpu_preserve.c
@@ -1043,9 +1043,10 @@ EXPORT_SYMBOL_GPL(cpu_preserved_set_workload_context);
  * low-power wait state.  Once %CPU_PRESERVED_DEAD is observed, invokes
  * arch_cpu_preserved_wait_dead() to wait for final hardware teardown.
  *
- * Return: 0 on success, -ENODEV if @cpu has no preserved state block, or
+ * Return: 0 on success, -ENODEV if @cpu has no preserved state block,
  *         -ETIMEDOUT if @cpu did not reach %CPU_PRESERVED_DEAD within
- *         %CPU_WAIT_DEAD_TIMEOUT_US microseconds.
+ *         %CPU_WAIT_DEAD_TIMEOUT_US microseconds, or the error of
+ *         arch_cpu_preserved_wait_dead() if @cpu may still run after it.
  */
 static int cpu_wait_dead(int cpu)
 {
@@ -1057,10 +1058,8 @@ static int cpu_wait_dead(int cpu)
 
 	for (i = 0; i < CPU_WAIT_DEAD_TIMEOUT_US / CPU_WAIT_DEAD_STEP_US; i++) {
 		cpu_preserved_inval(ser);
-		if (READ_ONCE(ser->workload) == CPU_PRESERVED_DEAD) {
-			arch_cpu_preserved_wait_dead(cpu);
-			return 0;
-		}
+		if (READ_ONCE(ser->workload) == CPU_PRESERVED_DEAD)
+			return arch_cpu_preserved_wait_dead(cpu);
 		if (i % CPU_WAIT_DEAD_KICK_STEPS == 0)
 			arch_cpu_preserved_kick(cpu);
 		udelay(CPU_WAIT_DEAD_STEP_US);
@@ -1379,14 +1378,17 @@ static int cpu_preserve(unsigned int cpu)
  *
  * Signals the CPU to exit the parking loop, cleans up preserved stack memory,
  * and restores the core to host scheduling via standard add_cpu().
+ *
+ * Return: 0 once @cpu has left its park loop, or if it was not preserved, or
+ * the error of cpu_wait_dead() if it did not stop.
  */
-static void cpu_unpreserve(unsigned int cpu)
+static int cpu_unpreserve(unsigned int cpu)
 {
 	int ret;
 
 	scoped_guard(mutex, &cpu_preserved_lock) {
 		if (!cpu_is_preserved(cpu))
-			return;
+			return 0;
 
 		cpu_signal_exit(cpu);
 		arch_cpu_preserved_kick(cpu);
@@ -1399,12 +1401,13 @@ static void cpu_unpreserve(unsigned int cpu)
 	 * here would stall every other preservation operation and every sysfs
 	 * reader for the entire window.
 	 */
-	if (cpu_wait_dead(cpu))
-		return;
+	ret = cpu_wait_dead(cpu);
+	if (ret)
+		return ret;
 
 	scoped_guard(mutex, &cpu_preserved_lock) {
 		if (!cpu_is_preserved(cpu))
-			return;
+			return 0;
 
 		__cpu_unpreserve_locked(cpu);
 	}
@@ -1413,6 +1416,7 @@ static void cpu_unpreserve(unsigned int cpu)
 	if (ret < 0)
 		pr_err("Failed to bring unpreserved cpu %u back online: %d\n",
 		       cpu, ret);
+	return 0;
 }
 
 /*
@@ -1621,6 +1625,26 @@ static int cpu_preserved_flb_retrieve(struct liveupdate_flb_op_args *argp)
 	return 0;
 }
 
+/*
+ * Report each CPU of the previous kernel that may still run from the memory it
+ * handed over: one this kernel keeps preserved, until cpu_unpreserve() takes
+ * it back.  Return true if there is one.
+ */
+static bool cpu_preserved_in_any_left(void)
+{
+	bool left = false;
+	int cpu;
+
+	lockdep_assert_held(&cpu_preserved_lock);
+
+	for_each_cpu(cpu, &cpu_preserved_incoming.mask) {
+		pr_err("CPU%d of the previous kernel may still run, keeping its CPU memory\n",
+		       cpu);
+		left = true;
+	}
+	return left;
+}
+
 static void cpu_preserved_flb_finish(struct liveupdate_flb_op_args *argp)
 {
 	struct cpu_preserved_as_ser *trans_as;
@@ -1631,6 +1655,12 @@ static void cpu_preserved_flb_finish(struct liveupdate_flb_op_args *argp)
 
 	ser = argp->obj;
 
+	/* A CPU of the previous kernel may still run from this memory. */
+	scoped_guard(mutex, &cpu_preserved_lock) {
+		if (cpu_preserved_in_any_left())
+			return;
+	}
+
 	trans_as = KHOSER_LOAD_PTR(ser->transition_as);
 	if (trans_as)
 		cpu_preserved_as_destroy(cpu_preserved_as_adopt(trans_as));
@@ -1826,7 +1856,9 @@ static void cpu_preserve_finish(struct liveupdate_file_op_args *args)
 	if (args->retrieve_status <= 0)
 		cpu_preserve_restore_incoming_cpu(args->session, fser);
 
-	cpu_unpreserve(fser->cpu);
+	if (cpu_unpreserve(fser->cpu))
+		pr_err("CPU%u did not stop, keeping the previous kernel's CPU memory\n",
+		       fser->cpu);
 
 	kho_restore_free(fser);
 }
@@ -1918,8 +1950,11 @@ static int __init cpu_preserve_early_init(void)
 	}
 
 	/* Retrieve incoming preserved CPUs before secondary CPU bringup */
-	if (liveupdate_enabled())
-		liveupdate_flb_get_incoming(&cpu_preserved_flb, &obj);
+	if (liveupdate_enabled() &&
+	    !liveupdate_flb_get_incoming(&cpu_preserved_flb, &obj)) {
+		/* LUO keeps the FLB until the last CPU file is finished. */
+		liveupdate_flb_put_incoming(&cpu_preserved_flb);
+	}
 
 	register_reboot_notifier(&cpu_preserve_reboot_nb);
 
-- 
2.47.3


