Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8280606A31A
	for <kexec@archiver.kernel.org>; Thu, 24 Dec 2026 12:46:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f+60wETb;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=sdvcx0bq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BJWeGmKm3IwW5zLv6Cba0PwfCnOwRHjRFsvs5zSzWJQ=; b=f+60wETbKGirvBhpeBDDeG0Nye
	ZSOa9kXPUfRZ7WxbXI56MB+wnxQUmwqAfIna2zECTgq/Qj+QKZFsRmsErtG2Ma7PRIrwXOqoEOUTk
	gAczs5i+dgeUBuH3pAqQ8BM2tAzkvfTRdX4QEWCVJVbuA5gNeApJOz8P/9QH6uK3Kq1Uy+JBTBkLk
	Xu1NAxr1qmU25kXPWKdEhWWYJ4wkV8BllovL55wwm+bqDpaemw2elCoI1IX3AUgkw55tKYSAjh5rH
	6eEErOT8lX/7j93Vy6aSKRDebxiCHitAggZjKxcCwwc7lV42M2irQg9KRMMipBTvX3YNqd2B5rP3H
	NFS1gFow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiDJ-0000000F7rC-1ZVd;
	Thu, 24 Dec 2026 12:46:33 +0000
Received: from pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com ([35.155.198.111])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiDG-0000000F7qH-0JNC;
	Thu, 24 Dec 2026 12:46:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1798116390; x=1829652390;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=BJWeGmKm3IwW5zLv6Cba0PwfCnOwRHjRFsvs5zSzWJQ=;
  b=sdvcx0bqBz1TUTODo0q/mjUa0VOZGaDnjDc1CgsnyirmWGIGqIyRfyLJ
   7QYZDlB0EdQrPIScx+HerORJPYM0dAspCSHRYTIq012hkkKiM0NCxXjUs
   8PX8htuu/D/OO6NAqJ5BqqRCKTJrdVTpiNj8pvpoLmtRrA2l3tRhbhI7T
   XRfL5LKxAtw81i/WFsnrTiF84ENxTIqBz7RxVzx//oYfypV+qOSF8LQV0
   BW8f+OhmX8wGKbdgheW0MMxhfneqRbPdCIQJ4FTz8mKxhsBhS2GT2mWPx
   uhiyH7oZvuAukA94AgUhf6w4FDLbWEMHiOhF1jk96FRItZSLuoB6IuaY+
   Q==;
X-CSE-ConnectionGUID: o9FdegYjSm+RVhczaamfgw==
X-CSE-MsgGUID: Q8i2Hzp8RH+uGusA3gDX+A==
X-IronPort-AV: E=Sophos;i="6.29,124,1794873600"; 
   d="scan'208";a="37798547"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 12:46:26 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.182:31274]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.40.20:2525] with esmtp (Farcaster)
 id 25875344-d56b-4790-be7b-6e7f7ea8a59f; Thu, 24 Dec 2026 12:46:26 +0000 (UTC)
X-Farcaster-Flow-ID: 25875344-d56b-4790-be7b-6e7f7ea8a59f
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.218) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Thu, 24 Dec 2026 12:46:25 +0000
Received: from dev-dsk-ddinoiu-1a-72ab907a.eu-west-1.amazon.com
 (172.19.107.143) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58; Thu, 24 Dec 2026
 12:46:23 +0000
From: Damian Dinoiu <ddinoiu@amazon.de>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>, Andrew Morton
	<akpm@linux-foundation.org>, Baoquan He <baoquan.he@linux.dev>, "Catalin
 Marinas" <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>
CC: David Woodhouse <dwmw@amazon.co.uk>, Evangelos Petrongonas
	<epetron@amazon.de>, <nh-open-source@amazon.com>,
	<liveupdate@lists.linux.dev>, <kexec@lists.infradead.org>,
	<linux-arm-kernel@lists.infradead.org>
Subject: [RFC PATCH 11/13] liveupdate: cpu_preserve: Check parked CPUs by hardware id at boot
Date: Thu, 24 Dec 2026 12:41:30 +0000
Message-ID: <20261224124132.27270-12-ddinoiu@amazon.de>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261224124132.27270-1-ddinoiu@amazon.de>
References: <20261224124132.27270-1-ddinoiu@amazon.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC002.ant.amazon.com (10.13.139.212) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_044630_162748_362C330A 
X-CRM114-Status: GOOD (  21.76  )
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

After a kexec, the incoming kernel keeps each parked CPU hidden from
its bringup until userspace finishes the CPU's file [1]. It hides the
CPU under the logical CPU number the previous kernel gave it, which can
change. If the boot CPU is different from the previous one, the wrong
CPUs are hidden.

Before hiding the CPUs, check that each one has the same logical
number here, by the hardware id in its mailbox. When one does not,
refuse the handover: hide no CPU and keep the previous kernel's CPU
memory reserved, and let the CPU files of the handover name no CPU.
The parked CPUs stay parked, since CPU_ON fails for them. Refuse the
handover the same way when a parked CPU is above nr_cpu_ids, with a
NULL object instead of an error: LUO latches a failed retrieve and
warns when the last CPU file is finished.

The outgoing kernel lists in the handover bitmap only the CPUs it
preserves itself, so that a CPU still hidden from the update before,
which has no filled mailbox, does not fail the check.

Link: https://lore.kernel.org/all/20260920193650.3373435-16-pasha.tatashin@soleen.com/ [1]
Signed-off-by: Damian Dinoiu <ddinoiu@amazon.de>
---
Ideally, the next kernel would translate the old logical CPU numbers to
new ones by the hardware id. That translation was removed from this RFC,
as it needs to be integrated with cpu_preserve first.

 kernel/liveupdate/cpu_preserve.c | 51 ++++++++++++++++++++++++++++++--
 1 file changed, 48 insertions(+), 3 deletions(-)

diff --git a/kernel/liveupdate/cpu_preserve.c b/kernel/liveupdate/cpu_preserve.c
index cc6349fdd4417..b26fc4e1de949 100644
--- a/kernel/liveupdate/cpu_preserve.c
+++ b/kernel/liveupdate/cpu_preserve.c
@@ -256,8 +256,9 @@ static void cpu_preserved_sync_global_ser(void)
 	if (!ser)
 		return;
 
+	/* Only this kernel's own preserved CPUs have mailboxes here. */
 	bitmap_to_arr64(ser->cpu_preserved_bitmap,
-			cpumask_bits(&cpu_preserved_mask), nr_cpu_ids);
+			cpumask_bits(&cpu_preserved_outgoing.mask), nr_cpu_ids);
 	if (cpu_preserved_text_pages) {
 		ser->text_runtime_pa = page_to_phys(cpu_preserved_text_pages);
 		ser->text_runtime_size =
@@ -1033,6 +1034,12 @@ EXPORT_SYMBOL_GPL(cpu_preserved_set_workload_context);
 #define CPU_WAIT_DEAD_STEP_US		100
 #define CPU_WAIT_DEAD_KICK_STEPS	50
 
+/*
+ * Whether this kernel took the parked CPUs of the previous kernel, see
+ * cpu_preserved_flb_retrieve().  Their CPU files name them only then.
+ */
+static bool cpu_preserved_in_taken;
+
 /**
  * cpu_wait_dead - Wait for a preserved CPU to exit the park loop and power down
  * @cpu: Logical CPU identifier.
@@ -1602,14 +1609,31 @@ static int cpu_preserved_flb_retrieve(struct liveupdate_flb_op_args *argp)
 			  nr_bits, nr_cpu_ids) < nr_bits) {
 		pr_err("preserved CPU above nr_cpu_ids=%u in handover data\n",
 		       nr_cpu_ids);
-		return -ERANGE;
+		goto refuse;
+	}
+
+	/*
+	 * Hiding a CPU by the wrong logical number would leave a parked CPU to
+	 * smp_init() and hide another one instead.  The next kernel gives
+	 * logical CPU 0 to the CPU that ran the kexec, so require every parked
+	 * CPU to have the same logical number here.
+	 */
+	pcpus = KHOSER_LOAD_PTR(ser->pcpus_runtime);
+	for_each_set_bit(cpu, (const unsigned long *)ser->cpu_preserved_bitmap,
+			 min_t(u64, nr_bits, nr_cpu_ids)) {
+		if (pcpus && cpu < ser->nr_pcpus)
+			cpu_preserved_inval(&pcpus[cpu]);
+		if (!pcpus || cpu >= ser->nr_pcpus || cpu == smp_processor_id() ||
+		    pcpus[cpu].hwid != arch_cpu_preserved_hwid(cpu)) {
+			pr_err("parked CPU%d is not CPU%d here\n", cpu, cpu);
+			goto refuse;
+		}
 	}
 
 	mutex_lock(&cpu_preserved_lock);
 	bitmap_from_arr64(cpumask_bits(&cpu_preserved_mask),
 			  ser->cpu_preserved_bitmap, min_t(u64, nr_bits, nr_cpu_ids));
 	cpumask_copy(&cpu_preserved_incoming.mask, &cpu_preserved_mask);
-	pcpus = KHOSER_LOAD_PTR(ser->pcpus_runtime);
 
 	if (pcpus) {
 		cpu_preserved_incoming.pcpus_ser = pcpus;
@@ -1621,8 +1645,20 @@ static int cpu_preserved_flb_retrieve(struct liveupdate_flb_op_args *argp)
 		set_cpu_present(cpu, false);
 	mutex_unlock(&cpu_preserved_lock);
 
+	cpu_preserved_in_taken = true;
 	argp->obj = ser;
 	return 0;
+
+refuse:
+	/*
+	 * Leave every parked CPU as it is, and the memory it runs from
+	 * reserved: with a NULL object the FLB finish frees nothing.  LUO
+	 * would latch a failed retrieve and warn when the last CPU file is
+	 * finished.
+	 */
+	pr_err("not taking the parked CPUs back, keeping their memory reserved\n");
+	argp->obj = NULL;
+	return 0;
 }
 
 /*
@@ -1831,6 +1867,9 @@ static int cpu_preserve_retrieve(struct liveupdate_file_op_args *args)
 		return -EINVAL;
 
 	fser = phys_to_virt(args->serialized_data);
+	/* The CPUs of a refused handover are not this kernel's to name. */
+	if (!cpu_preserved_in_taken)
+		return -ENODEV;
 
 	snprintf(path, sizeof(path),
 		 "/sys/devices/system/cpu/cpu%u/preserve", fser->cpu);
@@ -1853,6 +1892,12 @@ static void cpu_preserve_finish(struct liveupdate_file_op_args *args)
 		return;
 
 	fser = phys_to_virt(args->serialized_data);
+	if (!cpu_preserved_in_taken) {
+		/* A refused handover keeps the stack, as it keeps all of it. */
+		kho_restore_free(fser);
+		return;
+	}
+
 	if (args->retrieve_status <= 0)
 		cpu_preserve_restore_incoming_cpu(args->session, fser);
 
-- 
2.47.3


