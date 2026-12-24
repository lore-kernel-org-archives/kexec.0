Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 345C2606A31A
	for <kexec@archiver.kernel.org>; Thu, 24 Dec 2026 12:43:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nOm5U4j0;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=B4gU/0DO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1OWh1kn9dMElFDoNGWS+V6+JVu92QgMFM6z+0R5joS0=; b=nOm5U4j0qV7jW1xsRY5ee7Xnru
	+BerHFTG/lxnbQitTv7brwDXbcXW/hPXyylcwcMDKxLA7wCzu5xrb5LEf9ycIt+Crgxb/Lc/TCdXQ
	27WGS6HVG27FLDaUG65NsUeHsX8ndWFDQA16trWPR3V44X+NVvnxgekHZrJ7XfphsShfU7u382nv/
	iN/EifrMg/ZKRzPh4W6r7Jgg3dU4IQ7S/9yvnq3sjo7pZa39Zr5YY9TlE6I5YTPyLO5InbEmk/2Zg
	TKmDM3zE4REUTOJ78rK8k8lFSrMm7tZYTRRwqzDtPtdVotThPm5kFv5hZFSe+JPfn86kH6lNjQwQa
	AuJy8MDA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiA4-0000000F6X3-3nkm;
	Thu, 24 Dec 2026 12:43:12 +0000
Received: from pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com ([44.246.77.92])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiA2-0000000F6Vj-0oGs;
	Thu, 24 Dec 2026 12:43:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1798116190; x=1829652190;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=1OWh1kn9dMElFDoNGWS+V6+JVu92QgMFM6z+0R5joS0=;
  b=B4gU/0DO8EaZvQfbi3iHdxggKVD9grmC1bFREah/ViULi090Pt7V+cNh
   waOVTo3l6beCVwaL1PKHbMQinVAZzyhHzpjXWFuIdPLtYtoXtr9BNCPr3
   sajhb8bMSJeb0xBsiyzhrp1qzHN3Mj4IJFho+w2FIurazRykZxNsis7WF
   aNtBmV6vxy6p2f9mBijT3S23uZ6xCy+358zom5l1zaz1z10l2p0G0WicJ
   imSRFrMqsOuaUzqoPqyUmpeYi0Fr0QVfmhYMSrJl9uaRzrZZbSvTNSM+7
   APXTbQBfU31gR2ySP1EUGlGbibzQe6JTQLuDFl/21ml+RHNVXNi2gJZnZ
   Q==;
X-CSE-ConnectionGUID: 3fsCPgYRSuad83eMhShgKg==
X-CSE-MsgGUID: rmVo4csRQuqnBAEPsgz3LA==
X-IronPort-AV: E=Sophos;i="6.29,124,1794873600"; 
   d="scan'208";a="37837605"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 12:43:09 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:22733]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.51.75:2525] with esmtp (Farcaster)
 id 023e15cf-3495-493a-8b75-7247ddee0e3a; Thu, 24 Dec 2026 12:43:09 +0000 (UTC)
X-Farcaster-Flow-ID: 023e15cf-3495-493a-8b75-7247ddee0e3a
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Thu, 24 Dec 2026 12:43:09 +0000
Received: from dev-dsk-ddinoiu-1a-72ab907a.eu-west-1.amazon.com
 (172.19.107.143) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58; Thu, 24 Dec 2026
 12:43:06 +0000
From: Damian Dinoiu <ddinoiu@amazon.de>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>, Andrew Morton
	<akpm@linux-foundation.org>, Baoquan He <baoquan.he@linux.dev>, "Catalin
 Marinas" <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>
CC: David Woodhouse <dwmw@amazon.co.uk>, Evangelos Petrongonas
	<epetron@amazon.de>, <nh-open-source@amazon.com>,
	<liveupdate@lists.linux.dev>, <kexec@lists.infradead.org>,
	<linux-arm-kernel@lists.infradead.org>
Subject: [RFC PATCH 03/13] liveupdate: cpu_preserve: Extend the mailbox for cooperative kexec
Date: Thu, 24 Dec 2026 12:41:22 +0000
Message-ID: <20261224124132.27270-4-ddinoiu@amazon.de>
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
X-CRM114-CacheID: sfid-20261224_044310_310420_58914E69 
X-CRM114-Status: GOOD (  31.25  )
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
X-Spam-Status: No, score=-25.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Grow the per-CPU mailbox from 4 to 32 bytes, so that the next kernel can
take a parked CPU back without firmware. Add the CPU's hardware id, as
the next kernel may number the CPUs differently. Add a capability word,
whose only bit, COOP, says that the CPU can be released cooperatively.
Add the address to branch to on the cooperative kexec command and an
argument to pass there.

Add the PARKING word, for a CPU that has not reached its park loop yet,
the COOP command that will tell the CPU to exit the loop cooperatively,
and the RELEASED word, for a CPU that has left its loop cooperatively
for the next kernel. Number the words from one so that zero, which a
mailbox reads before any kernel writes it, is never a word.

Record in the global record the number of mailboxes, and a flag that
says whether its CPUs can be released cooperatively at all. arm64 uses
the MPIDR affinity fields as the hardware id.

Bump the FLB and CPU file handler compatible strings, so that a kernel
with the old layout accepts neither the handover nor the CPU files in
it, and drop struct oncore_session_ser, which nothing hands over.

Nothing sets the caps, the entry address or the flag yet, nothing writes
PARKING, COOP or RELEASED, and nothing reads the new fields.

Suggested-by: David Woodhouse <dwmw@amazon.co.uk>
Signed-off-by: Damian Dinoiu <ddinoiu@amazon.de>
---
The argument is for a boot path that hands the CPU a context, as the
parallel CPU bringup of [1] passes the idle task in x0. It can be seen
in use in the port of this series onto [1], in [2].

[1] https://lore.kernel.org/all/20261009100738.31288-1-will@kernel.org/
[2] https://git.infradead.org/users/ddinoiu/linux.git/shortlog/refs/heads/parallel-cooperative

 arch/arm64/kernel/cpu_preserve.c |   5 ++
 include/linux/cpu_preserve.h     |   9 +++
 include/linux/kho/abi/cpu.h      | 105 +++++++++++++++++++++----------
 kernel/liveupdate/cpu_preserve.c |   5 ++
 4 files changed, 90 insertions(+), 34 deletions(-)

diff --git a/arch/arm64/kernel/cpu_preserve.c b/arch/arm64/kernel/cpu_preserve.c
index 15de1ca090627..f1b7e41b003ee 100644
--- a/arch/arm64/kernel/cpu_preserve.c
+++ b/arch/arm64/kernel/cpu_preserve.c
@@ -61,6 +61,11 @@ int __cpu_preserved_text arch_cpu_preserved_mpidr_to_cpu(u64 mpidr)
 }
 EXPORT_SYMBOL_GPL(arch_cpu_preserved_mpidr_to_cpu);
 
+u64 arch_cpu_preserved_hwid(unsigned int cpu)
+{
+	return cpu_logical_map(cpu) & MPIDR_HWID_BITMASK;
+}
+
 bool __cpu_preserved_text arch_cpu_preserved_is_active(void)
 {
 	struct cpu_preserved_stack_context *sctx = cpu_preserved_get_stack_context();
diff --git a/include/linux/cpu_preserve.h b/include/linux/cpu_preserve.h
index 472fcf3933a25..7f4c1210159cb 100644
--- a/include/linux/cpu_preserve.h
+++ b/include/linux/cpu_preserve.h
@@ -312,6 +312,15 @@ int cpu_preserved_map_range(phys_addr_t pa, unsigned long va,
 			    size_t size, pgprot_t prot);
 int cpu_preserved_map_buffer(void *va, size_t size);
 
+/**
+ * arch_cpu_preserved_hwid - Hardware id of a CPU, as the next kernel sees it
+ * @cpu: Logical CPU identifier.
+ *
+ * Return: The architectural id of @cpu, which arch_cpu_preserved_mpidr_to_cpu()
+ * maps back to a logical CPU in the next kernel.
+ */
+u64 arch_cpu_preserved_hwid(unsigned int cpu);
+
 /**
  * arch_cpu_preserved_mpidr_to_cpu - Map an ARM64 MPIDR affinity value to a logical CPU ID
  * @mpidr: Hardware MPIDR affinity value.
diff --git a/include/linux/kho/abi/cpu.h b/include/linux/kho/abi/cpu.h
index f75bfb4c6161d..6dba57a5d9a60 100644
--- a/include/linux/kho/abi/cpu.h
+++ b/include/linux/kho/abi/cpu.h
@@ -7,11 +7,11 @@
 #ifndef _LINUX_KHO_ABI_CPU_H
 #define _LINUX_KHO_ABI_CPU_H
 
+#include <linux/bits.h>
 #include <linux/build_bug.h>
 #include <linux/kho/abi/kexec_handover.h>
 #include <linux/stddef.h>
 #include <linux/types.h>
-#include <uapi/linux/liveupdate.h>
 
 /**
  * DOC: CPU Preservation Live Update ABI
@@ -40,40 +40,97 @@
  * Changes are allowed provided the compatibility version is
  * incremented; however, backward/forward compatibility is only
  * guaranteed for kernels supporting the same ABI version.
+ *
+ * Logical CPU numbers are private to the kernel that assigned them: the next
+ * kernel may enumerate the CPUs in a different order, boot on a different
+ * CPU or have a smaller nr_cpu_ids.  The outgoing kernel's logical number is
+ * therefore an index into its own per-CPU arrays.  Each mailbox records the
+ * CPU's architectural hardware id, the MPIDR affinity fields on arm64, so that
+ * the next kernel can check that it gives the CPU the same logical number.
  */
 
 /* The compatibility string for preserved CPU FLB */
-#define CPU_PRESERVED_LUO_FLB_COMPATIBLE	"cpu_flb_v1"
+#define CPU_PRESERVED_LUO_FLB_COMPATIBLE	"cpu_flb_v3"
 
 /* The compatibility string for preserved CPU file handler */
-#define CPU_PRESERVED_LUO_FH_COMPATIBLE		"cpu_fh_v1"
+#define CPU_PRESERVED_LUO_FH_COMPATIBLE		"cpu_fh_v2"
 
+/*
+ * Zero is not a state: a mailbox reads zero until a kernel preserves its CPU,
+ * and again once that kernel has unpreserved it.
+ */
 enum cpu_preserved_workload {
-	CPU_PRESERVED_PARKED = 1,
-	CPU_PRESERVED_WORKLOAD = 2,
-	CPU_PRESERVED_EXITING = 3,
-	CPU_PRESERVED_DEAD = 4,
+	/* preserved, not in its loop yet */
+	CPU_PRESERVED_PARKING = 1,
+	/* waits in its loop, or a detached workload has yet to return */
+	CPU_PRESERVED_PARKED = 2,
+	/* a workload is attached; the CPU runs it from its loop */
+	CPU_PRESERVED_WORKLOAD = 3,
+	/* command: leave the loop, turn off */
+	CPU_PRESERVED_EXITING = 4,
+	/* left its loop, turning off */
+	CPU_PRESERVED_DEAD = 5,
+	/* command: enter the next kernel cooperatively */
+	CPU_PRESERVED_COOP = 6,
+	/* left its loop cooperatively for the next kernel */
+	CPU_PRESERVED_RELEASED = 7,
 };
 
+/* The CPU can be released cooperatively. */
+#define CPU_PRESERVED_CAP_COOP		BIT(0)
+
 /**
  * struct cpu_preserved_pcpu_ser - Per-CPU mailbox in preserved memory
  * @workload: Preserved workload state (enum cpu_preserved_workload).
+ * @caps:     How the CPU may be used, as CPU_PRESERVED_CAP_* bits.
+ * @hwid:     Hardware id of the CPU that uses this mailbox.
+ * @entry_pa: Where to branch to on %CPU_PRESERVED_COOP, or zero.
+ * @arg:      Reserved.
  */
 struct cpu_preserved_pcpu_ser {
 	u32 workload;
+	u32 caps;
+	u64 hwid;
+	u64 entry_pa;
+	u64 arg;
 } __packed;
 
+static_assert(sizeof(struct cpu_preserved_pcpu_ser) == 32);
+static_assert(offsetof(struct cpu_preserved_pcpu_ser, workload) == 0);
+static_assert(offsetof(struct cpu_preserved_pcpu_ser, caps) == 4);
+static_assert(offsetof(struct cpu_preserved_pcpu_ser, hwid) == 8);
+static_assert(offsetof(struct cpu_preserved_pcpu_ser, entry_pa) == 16);
+static_assert(offsetof(struct cpu_preserved_pcpu_ser, arg) == 24);
+
+/* Both kernels read these values in the mailbox across the kexec. */
+static_assert(CPU_PRESERVED_PARKING == 1 && CPU_PRESERVED_PARKED == 2 &&
+	      CPU_PRESERVED_WORKLOAD == 3 && CPU_PRESERVED_EXITING == 4 &&
+	      CPU_PRESERVED_DEAD == 5 && CPU_PRESERVED_COOP == 6 &&
+	      CPU_PRESERVED_RELEASED == 7);
+static_assert(BIT(0) == CPU_PRESERVED_CAP_COOP);
+
+/*
+ * The CPUs the record hands over can be released cooperatively: the kernel that
+ * wrote it prepared their entry into the next kernel.
+ */
+#define CPU_PRESERVED_GLOBAL_COOP	BIT(0)
+
 /**
  * struct cpu_preserved_global_ser - Global FLB serialization header
  * @nr_cpu_words:       Number of u64 words in @cpu_preserved_bitmap.
- * @reserved:           Must be zero.
+ * @nr_pcpus:           Number of mailboxes in @pcpus_runtime.
  * @text_runtime_pa:    Physical address of preserved CPU runtime text.
  * @text_runtime_size:  Size of preserved CPU runtime text in bytes.
  * @data_runtime_pa:    Physical address of preserved CPU runtime data.
  * @data_runtime_size:  Size of preserved CPU runtime data in bytes.
  * @pcpus_runtime:      Preservation pointer to struct cpu_preserved_pcpu_ser array.
  * @transition_as:      Preservation pointer to transition struct cpu_preserved_as_ser.
- * @cpu_preserved_bitmap: Bitmap of physical CPUs preserved across live update.
+ * @flags:              CPU_PRESERVED_GLOBAL_* bits.  Other bits are reserved
+ *                      and must be ignored.
+ * @reserved:           Must be zero.
+ * @cpu_preserved_bitmap: Bitmap of the @pcpus_runtime mailboxes in use, indexed
+ *                      like that array by the outgoing kernel's logical CPU
+ *                      number.
  *
  * The preserved-CPU bitmap is serialized as an explicitly sized array of u64
  * rather than as a cpumask_t: sizeof(cpumask_t) depends on NR_CPUS, so
@@ -82,13 +139,15 @@ struct cpu_preserved_pcpu_ser {
  */
 struct cpu_preserved_global_ser {
 	u32 nr_cpu_words;
-	u32 reserved;
+	u32 nr_pcpus;
 	u64 text_runtime_pa;
 	u64 text_runtime_size;
 	u64 data_runtime_pa;
 	u64 data_runtime_size;
 	DECLARE_KHOSER_PTR(pcpus_runtime, struct cpu_preserved_pcpu_ser *);
 	DECLARE_KHOSER_PTR(transition_as, struct cpu_preserved_as_ser *);
+	u32 flags;
+	u32 reserved;
 	u64 cpu_preserved_bitmap[];
 } __packed;
 
@@ -112,34 +171,12 @@ struct cpu_preserved_as_ser {
 
 static_assert(offsetof(struct cpu_preserved_as_ser, pgtable_pages) == 8);
 
-/**
- * struct oncore_session_ser - Serialized on-core session metadata
- * @session_name:  LUO session name.
- * @sess_pa:       Opaque physical address of preserved struct oncore_session
- *                 (retained for freeing across kexec, never dereferenced).
- * @as:            Preservation pointer to struct cpu_preserved_as_ser.
- * @nr_cpu_words:  Number of 64-bit words in @cpus_bitmap.
- * @reserved:      Must be zero.
- * @cpus_bitmap:   Bitmap of physical CPUs assigned to this on-core session.
- */
-struct oncore_session_ser {
-	char session_name[LIVEUPDATE_SESSION_NAME_LENGTH];
-	u64 sess_pa;
-	DECLARE_KHOSER_PTR(as, struct cpu_preserved_as_ser *);
-	u32 nr_cpu_words;
-	u32 reserved;
-	u64 cpus_bitmap[];
-} __packed;
-
-static_assert(offsetof(struct oncore_session_ser, cpus_bitmap) % sizeof(u64) == 0,
-	      "cpus_bitmap must be 64-bit aligned");
-
 /**
  * struct cpu_preserved_file_ser - Per-file serialized state for preserved CPU fd
- * @cpu:      Logical CPU identifier.
+ * @cpu:      Logical number of the CPU in the outgoing kernel, which is also
+ *            the index of its mailbox.
  * @reserved: Must be zero.
  * @stack_pa: Physical address of this CPU's preserved stack.
- * @oncore:   Preservation pointer to on-core session serialized metadata.
  */
 struct cpu_preserved_file_ser {
 	u32 cpu;
diff --git a/kernel/liveupdate/cpu_preserve.c b/kernel/liveupdate/cpu_preserve.c
index 6d5f32927ce19..a61f54c245c7a 100644
--- a/kernel/liveupdate/cpu_preserve.c
+++ b/kernel/liveupdate/cpu_preserve.c
@@ -1276,6 +1276,10 @@ static int cpu_preserve(unsigned int cpu)
 		ser = &outgoing->pcpus_ser[cpu];
 		pcpu = &outgoing->pcpus[cpu];
 		WRITE_ONCE(ser->workload, CPU_PRESERVED_PARKED);
+		ser->caps = 0;
+		ser->hwid = arch_cpu_preserved_hwid(cpu);
+		ser->entry_pa = 0;
+		ser->arg = 0;
 		pcpu->stack_pa = virt_to_phys(stack);
 		cpu_preserved_map_buffer(stack, CPU_PRESERVED_STACK_SIZE);
 		pcpu->pgd_pa = cpu_preserved_transition_as->pgd_pa;
@@ -1366,6 +1370,7 @@ static int cpu_preserved_flb_preserve(struct liveupdate_flb_op_args *argp)
 
 	memset(ser, 0, ser_sz);
 	ser->nr_cpu_words = nr_words;
+	ser->nr_pcpus = nr_cpu_ids;
 	cpu_preserved_global_ser = ser;
 	cpu_preserved_sync_global_ser();
 	mutex_unlock(&cpu_preserved_lock);
-- 
2.47.3


