Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7C1A606A31A
	for <kexec@archiver.kernel.org>; Thu, 24 Dec 2026 12:46:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jttfmVyj;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=tMTgkoqV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=f3Beu3XOev0Ov1WyxDcC3Am0tmxKk+9kBzIAJ+4OvKg=; b=jttfmVyjrkPocCSp9/aDbNFwir
	WLjxH7OUkoWpk1I9rclddznuRTENps0CrA2Qrsr8VhFRs0iyzvRv/4TigLtqk6CDFn9NlLbfKEdvy
	ect403QsWQxv/BWRhH/FuuLagz/A6zygfVO4XKop/Twp6QhcS/YG0j3kwQlULJPKjoTzy5T00qHNm
	2U1Kgojx9XkzNAyuBFj8yY0RCxtlZSYjUkUow5IBRGf+KF+IFGLn1YcAbhRqT6C6HI57d4+tIEe5Q
	SdM7NkRD5MGieuRS+uqwQUAe8DhNsKpt0VIQ0WwzTAmXDQmkgnAgNw/XNOHc0RpsWaX0edUiBc73R
	yf3GblsA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiDe-0000000F7xz-2Ws7;
	Thu, 24 Dec 2026 12:46:54 +0000
Received: from pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com ([35.162.73.231])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiDa-0000000F7x2-2ImK;
	Thu, 24 Dec 2026 12:46:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1798116410; x=1829652410;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=f3Beu3XOev0Ov1WyxDcC3Am0tmxKk+9kBzIAJ+4OvKg=;
  b=tMTgkoqVOO7YBs2U6zpJKXFYbb9T3Yw/uAtv3jsNSQDL3z8O48bUixvw
   1GiilQr4nC6wKJzpXRCkX3fsOZpJr8/SpnfzJ8KbmS4G6iSubrTJuz7tx
   lpbO3MYXZ1qvPwwqtWLBLfxao/zocju616+HOY0mfUnuZOsjI/Ym7GWfX
   yD2KKXruvnTT4xbrTj+bLU52vWr/gcUEK19GjEUQDnIeVTZFbQxbzOMPx
   RRRcdhs5PVVDmwayW/iPj+pnkFhVOnUlyWTNFOPIh17IIQtFrcbPOdyHJ
   I+6rB2hA7KnOtbYjorW9WiuNyGI0PMLnB/PnfJ8NBrUNJzy94FgiVlUkE
   Q==;
X-CSE-ConnectionGUID: D/ExeLtlRkWKMjvaeYT2fw==
X-CSE-MsgGUID: jWK6zLdkQwSKrYkUvevgCQ==
X-IronPort-AV: E=Sophos;i="6.29,124,1794873600"; 
   d="scan'208";a="37715196"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 12:46:50 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:22129]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.62.218:2525] with esmtp (Farcaster)
 id d4154c70-4f9e-4773-9611-f0b5eabbe253; Thu, 24 Dec 2026 12:46:49 +0000 (UTC)
X-Farcaster-Flow-ID: d4154c70-4f9e-4773-9611-f0b5eabbe253
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Thu, 24 Dec 2026 12:46:49 +0000
Received: from dev-dsk-ddinoiu-1a-72ab907a.eu-west-1.amazon.com
 (172.19.107.143) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58; Thu, 24 Dec 2026
 12:46:47 +0000
From: Damian Dinoiu <ddinoiu@amazon.de>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>, Andrew Morton
	<akpm@linux-foundation.org>, Baoquan He <baoquan.he@linux.dev>, "Catalin
 Marinas" <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>
CC: David Woodhouse <dwmw@amazon.co.uk>, Evangelos Petrongonas
	<epetron@amazon.de>, <nh-open-source@amazon.com>,
	<liveupdate@lists.linux.dev>, <kexec@lists.infradead.org>,
	<linux-arm-kernel@lists.infradead.org>
Subject: [RFC PATCH 12/13] liveupdate: cpu_preserve: Take back parked CPUs cooperatively at boot
Date: Thu, 24 Dec 2026 12:41:31 +0000
Message-ID: <20261224124132.27270-13-ddinoiu@amazon.de>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261224124132.27270-1-ddinoiu@amazon.de>
References: <20261224124132.27270-1-ddinoiu@amazon.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC004.ant.amazon.com (10.13.139.246) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_044650_669738_34C263F6 
X-CRM114-Status: GOOD (  29.88  )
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

After a live update kexec, the next kernel keeps a parked CPU hidden
until userspace finishes its CPU file, and only then brings it back
through PSCI CPU_OFF and CPU_ON. Until then the CPU is unusable, even
when it only waits in its park loop.

Release the CPUs that wait for it at boot instead. When hiding the
CPUs, check which ones are eligible for a cooperative release: present
CPUs that read PARKED and have CAP_COOP set. These CPUs stay present
and are marked for the cooperative release, which takes them out of the
preserved CPU masks. Every other preserved CPU is hidden.

When a released CPU does not come online within the five seconds that
__cpu_up() waits, it goes through the recall. If it did not take the
release yet, it is marked as preserved again and hidden, so that its
CPU file takes it back through firmware. A CPU that took the release
and still did not come online is left as it is.

Signed-off-by: Damian Dinoiu <ddinoiu@amazon.de>
---
 kernel/liveupdate/Kconfig        |   9 ++-
 kernel/liveupdate/cpu_preserve.c | 134 +++++++++++++++++++++++--------
 2 files changed, 106 insertions(+), 37 deletions(-)

diff --git a/kernel/liveupdate/Kconfig b/kernel/liveupdate/Kconfig
index b35743619b541..00327adb50b3a 100644
--- a/kernel/liveupdate/Kconfig
+++ b/kernel/liveupdate/Kconfig
@@ -121,8 +121,13 @@ config LIVEUPDATE_CPU
 	  Its execution context, state, and necessary page tables are handed
 	  over across the kexec transition using the KHO
 	  framework. The incoming kernel detects preserved cores during early
-	  boot and avoids bringing them up during smp_init(), keeping them
-	  isolated and running their assigned workloads.
+	  boot. When a core waits in its park loop, has run no workload there,
+	  and the outgoing kernel prepared it for cooperative kexec, smp_init()
+	  takes it back without calling firmware. The incoming kernel avoids
+	  bringing up every other preserved core during smp_init(), keeping it
+	  isolated and running its assigned workload until userspace finishes
+	  its CPU file. When a core has another logical number in the incoming
+	  kernel, that kernel takes none of them back.
 
 	  This capability is a core building block for live-updating virtual
 	  machine hosts (e.g. Caretaker/OrphanVM) without pausing or
diff --git a/kernel/liveupdate/cpu_preserve.c b/kernel/liveupdate/cpu_preserve.c
index b26fc4e1de949..d91b46a090168 100644
--- a/kernel/liveupdate/cpu_preserve.c
+++ b/kernel/liveupdate/cpu_preserve.c
@@ -39,24 +39,29 @@
  *     |                     PRESERVED_PARKED                        |
  *     |          (Removed from scheduler, loops in park)            |
  *     +-------------------------------------------------------------+
- *                                    |
- *                                    | [Live Update: kexec]
- *                                    v
- *     +-------------------------------------------------------------+
- *     |                     INCOMING PRESERVED                      |
- *     |         (Parked on-core, skipped in secondary boot)         |
- *     |       (State restored upon session retrieve; stays running) |
- *     +-------------------------------------------------------------+
- *                                    |
- *                                    | unpreserve / finish (via LUO session)
- *                                    v
- *     +-------------------------------------------------------------+
- *     |                          OFFLINE                            |
- *     |            (Park loop exited, architecturally idle)         |
- *     +-------------------------------------------------------------+
- *                                    |
- *                                    | automatic add_cpu()
- *                                    v
+ *                  |                                   |
+ *                  | [Live Update: kexec]              | unpreserve (via LUO fd)
+ *                  v                                   |
+ *     +---------------------------+                    |
+ *     |    INCOMING PRESERVED     |                    |
+ *     |  (Parked on-core or in a  |                    |
+ *     |  workload, found at boot) |                    |
+ *     +---------------------------+                    |
+ *        |                   |                         |
+ *        | park loop,        | other: skipped in       |
+ *        | cooperative:      | secondary boot, state   |
+ *        | released by       | restored on retrieve,   |
+ *        | smp_init()        | stays running until     |
+ *        |                   | unpreserve / finish     |
+ *        |                   | (via LUO session)       |
+ *        |                   v                         v
+ *        |    +------------------------------------------------+
+ *        |    |                    OFFLINE                     |
+ *        |    |   (Park loop exited, architecturally idle)     |
+ *        |    +------------------------------------------------+
+ *        |                             |
+ *        |                             | automatic add_cpu()
+ *        v                             v
  *     +-------------------------------------------------------------+
  *     |                          ONLINE                             |
  *     |                (Rejoined host scheduling)                   |
@@ -80,14 +85,20 @@
  *
  * 4. **Incoming boot:** During early boot, the incoming kernel restores the
  *    preserved CPU mask from the KHO FLB before secondary SMP bringup and
- *    skips bringing preserved cores online, maintaining isolation.
+ *    releases the preserved cores that wait in their park loop for
+ *    cooperative kexec during that bringup, without firmware.  It skips
+ *    bringing the other preserved cores online, maintaining isolation.  If
+ *    a core has a different logical number, it takes none of them back.
  *
  * 5. **Retrieval and unpreservation:** When userspace retrieves the session in
  *    the incoming kernel, it receives the open ``preserve`` file descriptor.
- *    Retrieving the session reconnects the descriptors and restores on-core session
- *    state while keeping the core running. Finalizing the session (``finish``)
- *    or closing the fd unpreserves the CPU, signaling the core to exit the
- *    parking loop and automatically restoring it online via add_cpu().
+ *    For a CPU that the incoming kernel kept preserved, retrieving the file
+ *    asks a workload on it to return to the park loop while keeping the core
+ *    running, and finishing the session (``finish``) unpreserves the CPU,
+ *    signaling the core to exit the parking loop and automatically restoring
+ *    it online via add_cpu().  A CPU taken back at boot is online already.
+ *    In the kernel that preserved the CPU, closing the LUO session before
+ *    the kexec unpreserves the CPU the same way.
  *
  * Architecture Requirements
  * =========================
@@ -157,6 +168,13 @@
  * cpu_preserved_should_exit() says so.  A CPU that waits in its park loop and
  * has seen no workload command since it got there also accepts the cooperative
  * kexec command on a system where that can work, see cpu_preserved_park_loop().
+ *
+ * A CPU that runs a workload when the kernel is replaced keeps running it in
+ * the next kernel, which keeps the CPU preserved until userspace finishes the
+ * CPU's file.  Retrieving the file asks the workload to return to the park
+ * loop, and finishing it turns the CPU off and starts it again through
+ * firmware.  When the next kernel refuses the handover, it can do neither,
+ * and leaves the CPU as it is.  No workload in this tree crosses a kexec.
  */
 
 #define pr_fmt(fmt) "cpu_preserve: " fmt
@@ -1533,6 +1551,18 @@ bool cpu_preserved_coop_recall(unsigned int cpu)
 	return true;
 }
 
+/*
+ * Boot may release cooperatively a present CPU that waits in its park
+ * loop, reading %CPU_PRESERVED_PARKED with %CPU_PRESERVED_CAP_COOP, when
+ * @coop is set.
+ */
+static bool cpu_preserved_coop_can_release(bool coop, bool present, u32 word,
+					   u32 caps)
+{
+	return coop && present && word == CPU_PRESERVED_PARKED &&
+	       (caps & CPU_PRESERVED_CAP_COOP);
+}
+
 /*
  * FLB Ops for Preserved CPUs
  */
@@ -1587,7 +1617,10 @@ static void cpu_preserved_flb_unpreserve(struct liveupdate_flb_op_args *argp)
 static int cpu_preserved_flb_retrieve(struct liveupdate_flb_op_args *argp)
 {
 	struct cpu_preserved_global_ser *ser;
-	struct cpu_preserved_pcpu_ser *pcpus;
+	struct cpu_preserved_pcpu_ser *pcpus, *mb;
+	bool coop;
+	u32 word, caps;
+	unsigned int nr_coop = 0;
 	u64 nr_bits;
 	int cpu;
 
@@ -1595,6 +1628,7 @@ static int cpu_preserved_flb_retrieve(struct liveupdate_flb_op_args *argp)
 		return -EINVAL;
 
 	ser = phys_to_virt(argp->data);
+	coop = ser->flags & CPU_PRESERVED_GLOBAL_COOP;
 	arch_cpu_preserved_early_init();
 
 	/*
@@ -1640,11 +1674,31 @@ static int cpu_preserved_flb_retrieve(struct liveupdate_flb_op_args *argp)
 		WRITE_ONCE(cpu_preserved_pcpus_va, pcpus);
 		cpu_preserved_clean(&cpu_preserved_pcpus_va);
 	}
+
+	/*
+	 * Leave a CPU that waits for cooperative kexec preserved and present,
+	 * for smp_init() to release it, see cpu_preserved_coop_release().
+	 * Hide every other one.
+	 */
+	for_each_cpu(cpu, &cpu_preserved_incoming.mask) {
+		mb = &pcpus[cpu];
+		/* The CPU stores its caps before it reports PARKED. */
+		word = smp_load_acquire(&mb->workload);
+		caps = READ_ONCE(mb->caps);
+		if (!cpu_preserved_coop_can_release(coop, cpu_present(cpu),
+						    word, caps)) {
+			set_cpu_present(cpu, false);
+			continue;
+		}
+		per_cpu(cpu_preserved_coop_ser, cpu) = mb;
+		cpumask_set_cpu(cpu, &cpu_preserved_coop_ready);
+		nr_coop++;
+	}
 	cpu_preserved_clean(&cpu_preserved_mask);
-	for_each_cpu(cpu, &cpu_preserved_mask)
-		set_cpu_present(cpu, false);
 	mutex_unlock(&cpu_preserved_lock);
 
+	if (nr_coop)
+		pr_info("cooperative kexec releases %u parked CPUs\n", nr_coop);
 	cpu_preserved_in_taken = true;
 	argp->obj = ser;
 	return 0;
@@ -1878,9 +1932,12 @@ static int cpu_preserve_retrieve(struct liveupdate_file_op_args *args)
 		return PTR_ERR(file);
 
 	args->file = file;
-	cpu_preserve_restore_incoming_cpu(args->session, fser);
-	cpu_preserved_detach_workload(fser->cpu);
 
+	/* One taken back cooperatively at boot is online already. */
+	if (cpu_preserved_is_incoming(fser->cpu)) {
+		cpu_preserve_restore_incoming_cpu(args->session, fser);
+		cpu_preserved_detach_workload(fser->cpu);
+	}
 	return 0;
 }
 
@@ -1898,13 +1955,20 @@ static void cpu_preserve_finish(struct liveupdate_file_op_args *args)
 		return;
 	}
 
-	if (args->retrieve_status <= 0)
-		cpu_preserve_restore_incoming_cpu(args->session, fser);
-
-	if (cpu_unpreserve(fser->cpu))
-		pr_err("CPU%u did not stop, keeping the previous kernel's CPU memory\n",
-		       fser->cpu);
-
+	/*
+	 * A CPU kept preserved at boot is taken back here.  Every other CPU of
+	 * the handover was released at boot, and left the stack the previous
+	 * kernel gave it: free that stack.
+	 */
+	if (cpu_preserved_is_incoming(fser->cpu)) {
+		if (args->retrieve_status <= 0)
+			cpu_preserve_restore_incoming_cpu(args->session, fser);
+		if (cpu_unpreserve(fser->cpu))
+			pr_err("CPU%u did not stop, keeping the previous kernel's CPU memory\n",
+			       fser->cpu);
+	} else if (fser->stack_pa) {
+		kho_restore_free(phys_to_virt(fser->stack_pa));
+	}
 	kho_restore_free(fser);
 }
 
-- 
2.47.3


