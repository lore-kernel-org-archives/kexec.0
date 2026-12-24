Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AA4E606A31A
	for <kexec@archiver.kernel.org>; Thu, 24 Dec 2026 12:45:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b8sCN/Me;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=fDLBHil6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AjnvqSZjpBXQYHYUvlKePCW+m1/OxtmuIvoR/s5lTAU=; b=b8sCN/MeUbT9b+LDNgSGxMTDQR
	U7u8G3jgukCEkOYEaLTRp2vQQyRP19y/F25irnmEAKcWeu9oT7QYOwzAsbGLPDRapU1+VI/QagMYt
	tWHUGVoJmHYl9SQZy9FA590hpXKnHXU8PAmvW4nbeK+S+pObDvgUfyAmP26cEOl46iHTBNbqM3P81
	DEDGDib8v4wX819CmnUJVXWcFZ4vroW7CK6BNR09V7TkO55hgiOEiFbPRKyYpnI3RPdvAjy1wiG4z
	r6m5S+OIwJAOSM0v8UCM008XhKg5hpmeORA9O9ZrZvxdZ0Z6/vU0IFRP15bGB95LnJ8cKR1aVU1FN
	pnBHB8AA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiCQ-0000000F7Zf-3AQk;
	Thu, 24 Dec 2026 12:45:38 +0000
Received: from pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com ([35.162.73.231])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiCO-0000000F7Yp-1p7S;
	Thu, 24 Dec 2026 12:45:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1798116336; x=1829652336;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=AjnvqSZjpBXQYHYUvlKePCW+m1/OxtmuIvoR/s5lTAU=;
  b=fDLBHil6HMP2QlNxVrCkFBJWA6TLtEppyyP5dv8ETmzr30hsvfgmBSIS
   f3sKaETxFedMXlK3ctwDXn36J3g7lQSHVoaGTS0QgWltGbI86MS5DubUj
   4fH3WvcprIIWJqW7v8TV+sDiAFYL2qZNC7VUuTKxiY3382ptrxTAd+FVu
   6gOyT5ZS3osonoqmrEvUy+9OPtwWpDKuxO74wlRjW4U1jTHOJgAdxmqia
   gyiCLl+p5aGj769DH6HidCIT8C3LlXvs56/eSM69DMkTozrYEyrR/zJ7B
   2eIJi+iwx6ACo9mAVwiIKu61m/VFZnNyloXJQ0hQyE0HQLdYsH5wmNThk
   A==;
X-CSE-ConnectionGUID: +TWDx4/zSYiJa1V0lGi2nA==
X-CSE-MsgGUID: KWa15fMQSYuIgzFEAmShoQ==
X-IronPort-AV: E=Sophos;i="6.29,124,1794873600"; 
   d="scan'208";a="37715072"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 12:45:32 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:7047]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.33.65:2525] with esmtp (Farcaster)
 id 9bc3cf87-e7bd-44ea-bf67-39c68510ccc4; Thu, 24 Dec 2026 12:45:32 +0000 (UTC)
X-Farcaster-Flow-ID: 9bc3cf87-e7bd-44ea-bf67-39c68510ccc4
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Thu, 24 Dec 2026 12:45:31 +0000
Received: from dev-dsk-ddinoiu-1a-72ab907a.eu-west-1.amazon.com
 (172.19.107.143) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58; Thu, 24 Dec 2026
 12:45:29 +0000
From: Damian Dinoiu <ddinoiu@amazon.de>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>, Andrew Morton
	<akpm@linux-foundation.org>, Baoquan He <baoquan.he@linux.dev>, "Catalin
 Marinas" <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>
CC: David Woodhouse <dwmw@amazon.co.uk>, Evangelos Petrongonas
	<epetron@amazon.de>, <nh-open-source@amazon.com>,
	<liveupdate@lists.linux.dev>, <kexec@lists.infradead.org>,
	<linux-arm-kernel@lists.infradead.org>
Subject: [RFC PATCH 09/13] liveupdate: cpu_preserve: Release parked CPUs from boot_secondary()
Date: Thu, 24 Dec 2026 12:41:28 +0000
Message-ID: <20261224124132.27270-10-ddinoiu@amazon.de>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261224124132.27270-1-ddinoiu@amazon.de>
References: <20261224124132.27270-1-ddinoiu@amazon.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC003.ant.amazon.com (10.13.139.252) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_044536_529702_3730C414 
X-CRM114-Status: GOOD (  25.91  )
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

A CPU that waits in its park loop is still on, so firmware refuses PSCI
CPU_ON for it. Release such a CPU from boot_secondary() instead: write
the physical address of secondary_entry into its mailbox, then replace
PARKED with COOP, and wake it. The CPU then jumps to the trampoline of
the cooperative page and from there into secondary_entry, where CPU_ON
would start it, so the rest of the bringup is unchanged. Each CPU is
released at most once, and every other present CPU still goes through
firmware.

boot_secondary() releases this way only a preserved CPU whose mailbox
reads PARKED with CAP_COOP. The release checks both, and fails with
-EBUSY when the word is not PARKED or the caps lack CAP_COOP.
boot_secondary() then returns that error instead of calling firmware, so
a CPU that is still on in its loop is never handed to CPU_ON. The
release also marks such a CPU not present, so that a later online does
not send it CPU_ON either, and it stays hidden until its CPU file is
finished.

A released CPU that does not come online within the five seconds the
bringup waits may still take the release later, while another CPU is
brought up, and start on the idle task and stack that secondary_data
holds for that other CPU. On that timeout, take the command back:
replace COOP with PARKED, so that the CPU stays in its park loop, as a
CPU that was never released does. The loop takes COOP before it leaves,
so the replacement succeeds only if the CPU has not left, and such a CPU
is then not counted as stuck in the kernel.

A released CPU leaves the preserved CPU masks. When the recall takes
the command back, it puts the CPU back in the masks and marks it not
present, so that the CPU stays preserved until its CPU file is
finished, as a CPU that is not released. The release first forgets a
release by an earlier bringup of the same CPU, so that the recall only
acts on the release of its own bringup.

No CPU is ready for release yet.

Suggested-by: David Woodhouse <dwmw@amazon.co.uk>
Signed-off-by: Damian Dinoiu <ddinoiu@amazon.de>
---
 arch/arm64/kernel/smp.c          |   9 +++
 include/linux/cpu_preserve.h     |  13 ++++
 kernel/liveupdate/cpu_preserve.c | 107 +++++++++++++++++++++++++++++++
 3 files changed, 129 insertions(+)

diff --git a/arch/arm64/kernel/smp.c b/arch/arm64/kernel/smp.c
index 00f6aae10fa06..0bfab381c312d 100644
--- a/arch/arm64/kernel/smp.c
+++ b/arch/arm64/kernel/smp.c
@@ -102,6 +102,12 @@ static inline int op_cpu_kill(unsigned int cpu)
 static int boot_secondary(unsigned int cpu, struct task_struct *idle)
 {
 	const struct cpu_operations *ops = get_cpu_ops(cpu);
+	int ret;
+
+	/* A CPU parked for a live update may enter from its park loop. */
+	ret = cpu_preserved_coop_release(cpu, __pa_symbol(secondary_entry));
+	if (ret != -ENOENT)
+		return ret;
 
 	if (ops->cpu_boot)
 		return ops->cpu_boot(cpu);
@@ -142,6 +148,9 @@ int __cpu_up(unsigned int cpu, struct task_struct *idle)
 
 	pr_crit("CPU%u: failed to come online\n", cpu);
 	secondary_data.task = NULL;
+	/* A released CPU that never left its park loop stays in it. */
+	if (cpu_preserved_coop_recall(cpu))
+		return -EIO;
 	status = READ_ONCE(secondary_data.status);
 	if (status == CPU_MMU_OFF)
 		status = READ_ONCE(__early_cpu_boot_status);
diff --git a/include/linux/cpu_preserve.h b/include/linux/cpu_preserve.h
index c4ef6e50ee75f..4fa29292793d4 100644
--- a/include/linux/cpu_preserve.h
+++ b/include/linux/cpu_preserve.h
@@ -113,6 +113,8 @@ int cpu_preserved_attach_workload(int cpu,
 				  void (*entry_fn)(void *data), void *data);
 int cpu_preserved_detach_workload(int cpu);
 void cpu_preserved_set_workload_context(int cpu, void *ctx, phys_addr_t pgd_pa);
+int cpu_preserved_coop_release(unsigned int cpu, phys_addr_t entry_pa);
+bool cpu_preserved_coop_recall(unsigned int cpu);
 
 /**
  * cpu_preserved_report_dead - Park preserved CPU when reporting dead in hotplug
@@ -399,6 +401,17 @@ static inline int cpu_preserved_detach_workload(int cpu)
 	return -EOPNOTSUPP;
 }
 
+static inline int cpu_preserved_coop_release(unsigned int cpu,
+					     phys_addr_t entry_pa)
+{
+	return -ENOENT;
+}
+
+static inline bool cpu_preserved_coop_recall(unsigned int cpu)
+{
+	return false;
+}
+
 static inline void cpu_preserved_set_workload_context(int cpu, void *ctx,
 						      phys_addr_t pgd_pa) {}
 static inline void arch_cpu_preserved_kick(int cpu) {}
diff --git a/kernel/liveupdate/cpu_preserve.c b/kernel/liveupdate/cpu_preserve.c
index d0479673776bb..4b661db413fb4 100644
--- a/kernel/liveupdate/cpu_preserve.c
+++ b/kernel/liveupdate/cpu_preserve.c
@@ -1415,6 +1415,113 @@ static void cpu_unpreserve(unsigned int cpu)
 		       cpu, ret);
 }
 
+/*
+ * Cooperative kexec in the next kernel: the CPUs the previous kernel parked
+ * that the boot path may take back, the mailbox of each, and the ones it has
+ * released.
+ */
+static cpumask_t cpu_preserved_coop_ready;
+static cpumask_t cpu_preserved_coop_released;
+static DEFINE_PER_CPU(struct cpu_preserved_pcpu_ser *, cpu_preserved_coop_ser);
+
+/**
+ * cpu_preserved_coop_release - Release a parked CPU instead of starting it
+ * @cpu: Logical CPU number.
+ * @entry_pa: Physical address firmware would start the CPU at.
+ *
+ * If @cpu waits in its park loop, make it branch to @entry_pa with the MMU
+ * off, and stop preserving it.
+ *
+ * Context: CPU bringup, with the CPU hotplug locks held.  Takes
+ * cpu_preserved_lock.
+ * Return: 0 if @cpu was released, -ENOENT if firmware is to start it, or
+ * -EBUSY if it is on but cannot be released.  It then stays preserved and not
+ * present until its CPU file is finished.
+ */
+int cpu_preserved_coop_release(unsigned int cpu, phys_addr_t entry_pa)
+{
+	struct cpu_preserved_pcpu_ser *ser;
+
+	if (cpu >= nr_cpu_ids)
+		return -ENOENT;
+	/* Forget a release by an earlier bringup of @cpu. */
+	cpumask_clear_cpu(cpu, &cpu_preserved_coop_released);
+	if (!cpumask_test_cpu(cpu, &cpu_preserved_coop_ready))
+		return -ENOENT;
+
+	guard(mutex)(&cpu_preserved_lock);
+	/* Firmware starts one that its CPU file took back. */
+	if (!cpumask_test_and_clear_cpu(cpu, &cpu_preserved_coop_ready) ||
+	    !cpu_preserved_is_incoming(cpu))
+		return -ENOENT;
+
+	ser = READ_ONCE(per_cpu(cpu_preserved_coop_ser, cpu));
+	WRITE_ONCE(ser->entry_pa, entry_pa);
+	WRITE_ONCE(ser->arg, 0);
+	/* Pairs with the load-acquire in cpu_preserved_park_loop(). */
+	if (cmpxchg(&ser->workload, CPU_PRESERVED_PARKED,
+		    CPU_PRESERVED_COOP) != CPU_PRESERVED_PARKED) {
+		set_cpu_present(cpu, false);
+		return -EBUSY;
+	}
+	cpu_preserved_inval(ser);
+	if (!(READ_ONCE(ser->caps) & CPU_PRESERVED_CAP_COOP)) {
+		if (cmpxchg(&ser->workload, CPU_PRESERVED_COOP,
+			    CPU_PRESERVED_PARKED) == CPU_PRESERVED_COOP)
+			cpu_preserved_clean(ser);
+		set_cpu_present(cpu, false);
+		return -EBUSY;
+	}
+	cpu_preserved_clean(ser);
+	cpumask_clear_cpu(cpu, &cpu_preserved_mask);
+	cpumask_clear_cpu(cpu, &cpu_preserved_incoming.mask);
+	cpu_preserved_clean(&cpu_preserved_mask);
+	arch_cpu_preserved_kick(cpu);
+	cpumask_set_cpu(cpu, &cpu_preserved_coop_released);
+
+	pr_debug("CPU%u: cooperative kexec takes it from its park loop\n", cpu);
+	return 0;
+}
+
+/**
+ * cpu_preserved_coop_recall - Take back the release of a late CPU
+ * @cpu: Logical CPU number.
+ *
+ * Called when @cpu, released by cpu_preserved_coop_release(), did not come
+ * online in time.  If it is still in its park loop, keep it there, preserved
+ * and not present until its CPU file is finished, so that it cannot start
+ * later during another CPU's bringup.
+ *
+ * Context: As cpu_preserved_coop_release().
+ * Return: %true if @cpu stays in its park loop.
+ */
+bool cpu_preserved_coop_recall(unsigned int cpu)
+{
+	struct cpu_preserved_pcpu_ser *ser;
+
+	if (cpu >= nr_cpu_ids)
+		return false;
+
+	guard(mutex)(&cpu_preserved_lock);
+	if (!cpumask_test_and_clear_cpu(cpu, &cpu_preserved_coop_released))
+		return false;
+
+	ser = READ_ONCE(per_cpu(cpu_preserved_coop_ser, cpu));
+	if (cmpxchg(&ser->workload, CPU_PRESERVED_COOP,
+		    CPU_PRESERVED_PARKED) != CPU_PRESERVED_COOP)
+		return false;
+	cpu_preserved_clean(ser);
+
+	/* As cpu_die_early() does, mark it not present during its bringup. */
+	cpumask_set_cpu(cpu, &cpu_preserved_mask);
+	cpumask_set_cpu(cpu, &cpu_preserved_incoming.mask);
+	cpu_preserved_clean(&cpu_preserved_mask);
+	set_cpu_present(cpu, false);
+	pr_err("CPU%u: cooperative release taken back, the CPU stays preserved until its CPU file is finished\n",
+	       cpu);
+	return true;
+}
+
 /*
  * FLB Ops for Preserved CPUs
  */
-- 
2.47.3


