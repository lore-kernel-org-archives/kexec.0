Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB016606A31F
	for <kexec@archiver.kernel.org>; Thu, 24 Dec 2026 12:45:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jt5BSjY8;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=GKiopETG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8lF6Ev829FA2W6O/9TNFE3fxcQmrJ3xOb3/t6egkCYg=; b=jt5BSjY8+fpgVfyqPwGq8vy05t
	LT8G0VqkeFLUIvfdHqlCecVch7KhLdMH5Lkp/D1ia/sCvvLSlSHsguT/6P3B/dFr496Hdgcl9wSZF
	W4zelqejtZxMo05S3r8uPYTuN9rvg2BInZxRPKNkm2Ch9mBXgR4Y707FuZSTDAzJMSlZmFKafZV42
	+x2z3D32ROBVIvKnXfdxmeKFigxo27UO7IqVGNRNinaNd1M9NJFfk5GyYFuAfgag7UlE+IEz7IWH5
	uD6s7+ho8WHOLDpQ6y+fIF4n+1xVsM3COEiR3Ef6Z0LjOgZFUUP8Cfs0seJunRs0rF2Cm5IMrSWj0
	uCODQtWw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiC3-0000000F7R3-20LD;
	Thu, 24 Dec 2026 12:45:15 +0000
Received: from pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com ([50.112.246.219])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiC0-0000000F7QG-1F0J;
	Thu, 24 Dec 2026 12:45:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1798116312; x=1829652312;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=8lF6Ev829FA2W6O/9TNFE3fxcQmrJ3xOb3/t6egkCYg=;
  b=GKiopETG7J4EqtXVQM1f9fiYKEeYJe+QmkkZz/a2sMTZngeXsIZOvKQI
   ber5SEr05TwTeS3hV+W/qSlh4GRhh2i7P4iVr6QDmkVh26klDdv4LsYE5
   4TT0uAJLNvB5aJWkKUq4YNV50AUVeXTBn4FO1I5OOqOjrXIe93t+StCp0
   RLhD4YGVkuJ+zG1Bl+RX+NmeNQv+suxp/mjaMaDedjpwUnxgjoRto5r5T
   cdbCitCPQt9LRRkUzX4LNMW4VoY3w75H96WnSH8FnzjQVGNOhHAY2eS96
   is/ziC/D4gKsYP9rMBYFl1ZEKZtCGBom+Ipr7oAFbx9z7A418o6HjjdEB
   A==;
X-CSE-ConnectionGUID: N5iBJ14eRSaNlrMzCeDYcg==
X-CSE-MsgGUID: 4oN9wVeOQOyNivm2R+MxfQ==
X-IronPort-AV: E=Sophos;i="6.29,124,1794873600"; 
   d="scan'208";a="37685194"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 12:45:08 +0000
Received: from EX19MTAUWA002.ant.amazon.com [205.251.233.234:22326]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.40.20:2525] with esmtp (Farcaster)
 id 89274481-d7e1-4491-8a51-d0056500c2f8; Thu, 24 Dec 2026 12:45:08 +0000 (UTC)
X-Farcaster-Flow-ID: 89274481-d7e1-4491-8a51-d0056500c2f8
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA002.ant.amazon.com (10.250.64.202) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Thu, 24 Dec 2026 12:45:07 +0000
Received: from dev-dsk-ddinoiu-1a-72ab907a.eu-west-1.amazon.com
 (172.19.107.143) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58; Thu, 24 Dec 2026
 12:45:05 +0000
From: Damian Dinoiu <ddinoiu@amazon.de>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>, Andrew Morton
	<akpm@linux-foundation.org>, Baoquan He <baoquan.he@linux.dev>, "Catalin
 Marinas" <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>
CC: David Woodhouse <dwmw@amazon.co.uk>, Evangelos Petrongonas
	<epetron@amazon.de>, <nh-open-source@amazon.com>,
	<liveupdate@lists.linux.dev>, <kexec@lists.infradead.org>,
	<linux-arm-kernel@lists.infradead.org>
Subject: [RFC PATCH 08/13] liveupdate: cpu_preserve: Let the park loop enter the next kernel
Date: Thu, 24 Dec 2026 12:41:27 +0000
Message-ID: <20261224124132.27270-9-ddinoiu@amazon.de>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261224124132.27270-1-ddinoiu@amazon.de>
References: <20261224124132.27270-1-ddinoiu@amazon.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA002.ant.amazon.com (10.13.139.96) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_044512_422756_1F28A483 
X-CRM114-Status: GOOD (  29.53  )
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

The cooperative page has no caller yet, so a parked CPU can still come
back only through firmware. Call it from the park loop.

When the kernel sets up the buffer its parked CPUs run from, it prepares
the page, once, and from then on the global record says that the CPUs it
hands over can be released cooperatively. The CPU then advertises that
it can be released this way when it reaches its park loop: it runs its
architecture setup, sets COOP in its mailbox caps, and only then reports
PARKED, so a kernel that reads PARKED also reads the capability. When
the next kernel writes the COOP command, the loop takes it by replacing
it with RELEASED, unless a recall replaced it first, cleans the mailbox
and calls arch_cpu_preserved_enter_kernel(), and the CPU enters the next
kernel. The loop reads and takes the word with acquire semantics, so
that it reads the entry address and the argument only after the command.

A workload can change CPU state that the entry into the next kernel does
not reset, and only the workload knows what it leaves behind, so each
workload should set the caps on its own transitions. No workload in this
tree does, so for now the loop drops COOP for every workload: when it
sees a WORKLOAD command, it drops COOP from its caps before it runs the
workload, and ignores the COOP command from then on: such a CPU can come
back only through firmware. On an exit command the loop clears its caps
and leaves.

Describe the workload interface in the overview of the file without the
On-Core hooks, which are not in this tree.

Suggested-by: David Woodhouse <dwmw@amazon.co.uk>
Signed-off-by: Damian Dinoiu <ddinoiu@amazon.de>
---
 kernel/liveupdate/cpu_preserve.c | 102 +++++++++++++++++++++++++------
 1 file changed, 85 insertions(+), 17 deletions(-)

diff --git a/kernel/liveupdate/cpu_preserve.c b/kernel/liveupdate/cpu_preserve.c
index a20e0a1bc8801..d0479673776bb 100644
--- a/kernel/liveupdate/cpu_preserve.c
+++ b/kernel/liveupdate/cpu_preserve.c
@@ -72,8 +72,7 @@
  * 2. **Preservation via LUO:** Userspace opens this file and registers the fd
  *    with LUO. Preserving the file offlines the core from host scheduling,
  *    migrates its interrupts and tasks, and transitions the CPU from online
- *    into the parked state (cpu_preserved_park()). Preservation integrates with
- *    the On-Core framework (oncore_session_add_cpu()).
+ *    into the parked state (cpu_preserved_park()).
  *
  * 3. **KHO and memory preservation:** The parking loop, dedicated preserved
  *    CPU stacks, runtime execution buffers outside Scratch memory, and
@@ -152,16 +151,12 @@
  * Workload Integration
  * ====================
  *
- * Physical cores preserved across live update execute payloads managed by the
- * On-Core execution framework. CPU preservation integrates directly with On-Core
- * session lifecycle:
- *
- * - On-Core assigns jobs to preserved cores via cpu_preserved_attach_workload().
- * - When a CPU file is preserved or unpreserved, oncore_session_add_cpu() and
- *   oncore_session_remove_cpu() update the session CPU bitmap.
- * - At kexec handover, oncore_session_get_ser() serializes the session state into
- *   the preserved CPU file descriptor, and oncore_session_restore() reconstructs
- *   the session in the incoming kernel.
+ * A parked CPU runs at most one workload at a time, attached with
+ * cpu_preserved_attach_workload() and removed with
+ * cpu_preserved_detach_workload().  The workload returns to the park loop when
+ * cpu_preserved_should_exit() says so.  A CPU that waits in its park loop and
+ * has seen no workload command since it got there also accepts the cooperative
+ * kexec command on a system where that can work, see cpu_preserved_park_loop().
  */
 
 #define pr_fmt(fmt) "cpu_preserve: " fmt
@@ -217,6 +212,14 @@ static struct cpu_preserved_state cpu_preserved_outgoing;
 static cpumask_t cpu_preserved_mask __cpu_preserved_data;
 static struct cpu_preserved_pcpu_ser *cpu_preserved_pcpus_va __cpu_preserved_data;
 static struct cpu_preserved_pcpu *cpu_preserved_host_pcpus_va __cpu_preserved_data;
+
+/*
+ * The caps a CPU stores in its mailbox when it starts to wait in its park loop.
+ * cpu_preserved_init_runtime_buffer() adds %CPU_PRESERVED_CAP_COOP, and the
+ * global record then says so, once the architecture has prepared the entry
+ * into the next kernel.
+ */
+static u32 cpu_preserved_loop_caps __cpu_preserved_data;
 static struct cpu_preserved_global_ser *cpu_preserved_global_ser;
 
 static struct page *cpu_preserved_text_pages;
@@ -268,6 +271,9 @@ static void cpu_preserved_sync_global_ser(void)
 	KHOSER_STORE_PTR(ser->pcpus_runtime, cpu_preserved_outgoing.pcpus_ser);
 	KHOSER_STORE_PTR(ser->transition_as,
 			 cpu_preserved_transition_as ? cpu_preserved_transition_as->ser : NULL);
+	ser->flags = 0;
+	if (READ_ONCE(cpu_preserved_loop_caps) & CPU_PRESERVED_CAP_COOP)
+		ser->flags |= CPU_PRESERVED_GLOBAL_COOP;
 	cpu_preserved_clean_sz(ser,
 			       struct_size(ser, cpu_preserved_bitmap, ser->nr_cpu_words));
 }
@@ -670,6 +676,22 @@ static int cpu_preserved_init_runtime_buffer(void)
 	arch_cpu_preserved_set_transition_as(cpu_preserved_transition_as);
 
 	cpu_preserved_preserve_runtime_buffer();
+
+	/*
+	 * Let the CPUs this kernel parks enter the next kernel from their park
+	 * loop, where the architecture supports it.  Without it, a parked CPU
+	 * can come back only through firmware.
+	 */
+	scoped_guard(mutex, &cpu_preserved_as_map_lock)
+		ret = arch_cpu_preserved_coop_prepare(cpu_preserved_transition_as,
+						      cpu_preserved_get_text_pa());
+	if (!ret) {
+		cpu_preserved_loop_caps |= CPU_PRESERVED_CAP_COOP;
+		cpu_preserved_clean(&cpu_preserved_loop_caps);
+	} else if (ret != -EOPNOTSUPP) {
+		pr_warn("cannot prepare the cooperative page, parked CPUs can come back only through firmware: %d\n",
+			ret);
+	}
 	return 0;
 
 err_free:
@@ -1049,6 +1071,19 @@ static int cpu_wait_dead(int cpu)
 	return -ETIMEDOUT;
 }
 
+/*
+ * Report in the mailbox how the CPU may be used now.  The park loop stores its
+ * caps when it starts waiting and when it sees a %CPU_PRESERVED_WORKLOAD
+ * command, and zero when it leaves on %CPU_PRESERVED_EXITING or
+ * %CPU_PRESERVED_DEAD.
+ */
+static void __cpu_preserved_text
+cpu_preserved_set_caps(struct cpu_preserved_pcpu_ser *ser, u32 caps)
+{
+	WRITE_ONCE(ser->caps, caps);
+	cpu_preserved_clean(ser);
+}
+
 static void __cpu_preserved_text
 cpu_preserved_run_workload(struct cpu_preserved_pcpu_ser *ser,
 			   struct cpu_preserved_pcpu *pcpu)
@@ -1078,32 +1113,65 @@ STACK_FRAME_NON_STANDARD(cpu_preserved_run_workload);
  *
  * Core execution loop executed on the dedicated preserved stack in
  * __cpu_preserved_text.  Waits in low-power park state, dispatches attached
- * workload callbacks, and exits when the CPU is unpreserved and reclaimed.
+ * workload callbacks, enters the next kernel on %CPU_PRESERVED_COOP, and exits
+ * when the CPU is unpreserved and reclaimed.
+ *
+ * When the CPU starts to wait here, it stores cpu_preserved_loop_caps in its
+ * mailbox caps, and it reports %CPU_PRESERVED_PARKED only once it has stored
+ * them.
  */
 void __cpu_preserved_text cpu_preserved_park_loop(int cpu)
 {
 	struct cpu_preserved_pcpu_ser *ser = cpu_preserved_get_pcpu_ser(cpu);
 	struct cpu_preserved_pcpu *pcpu = cpu_preserved_get_pcpu(cpu);
+	u32 caps;
 
 	if (!ser)
 		return;
 
-	/* Leaves a command written before the CPU got here in place. */
+	arch_cpu_preserved_park_init(cpu);
+
+	cpu_preserved_inval(&cpu_preserved_loop_caps);
+	caps = READ_ONCE(cpu_preserved_loop_caps);
+	cpu_preserved_set_caps(ser, caps);
+	/* Fully ordered; leaves a command written meanwhile in place. */
 	if (cmpxchg(&ser->workload, CPU_PRESERVED_PARKING,
 		    CPU_PRESERVED_PARKED) == CPU_PRESERVED_PARKING)
 		cpu_preserved_clean(ser);
 
-	arch_cpu_preserved_park_init(cpu);
-
 	for (;;) {
 		cpu_preserved_inval(ser);
-		switch (READ_ONCE(ser->workload)) {
+		/*
+		 * Pairs with the fully ordered cmpxchg that writes
+		 * %CPU_PRESERVED_COOP, whose data the loop reads after the
+		 * word.
+		 */
+		switch (smp_load_acquire(&ser->workload)) {
 		case CPU_PRESERVED_EXITING:
 		case CPU_PRESERVED_DEAD:
+			cpu_preserved_set_caps(ser, 0);
 			return;
 		case CPU_PRESERVED_WORKLOAD:
+			/* For good: this CPU is not released cooperatively. */
+			caps &= ~CPU_PRESERVED_CAP_COOP;
+			cpu_preserved_set_caps(ser, caps);
 			cpu_preserved_run_workload(ser, pcpu);
 			break;
+		case CPU_PRESERVED_COOP:
+			/* A CPU that has seen a workload here ignores COOP. */
+			if (!(caps & CPU_PRESERVED_CAP_COOP)) {
+				arch_cpu_preserved_park_wait();
+				break;
+			}
+			/* Takes the command, unless a recall replaced it first. */
+			if (cmpxchg_acquire(&ser->workload, CPU_PRESERVED_COOP,
+					    CPU_PRESERVED_RELEASED) !=
+			    CPU_PRESERVED_COOP)
+				break;
+			/* Cleans the mailbox before this CPU turns its caches off. */
+			cpu_preserved_clean(ser);
+			arch_cpu_preserved_enter_kernel(READ_ONCE(ser->entry_pa),
+							READ_ONCE(ser->arg));
 		default:
 			arch_cpu_preserved_park_wait();
 			break;
-- 
2.47.3


