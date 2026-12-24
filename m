Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 382BC606A31A
	for <kexec@archiver.kernel.org>; Thu, 24 Dec 2026 12:44:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DbCtvSQr;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=f0bPrSVC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/iRtVaYoSIIta6rAZnFTnstbkQmUyU5Y/Gi+v/oYHt0=; b=DbCtvSQr92DuR0Ruj+BYxGgOav
	H/Z/ifnKkKsqS/esbezxwYBIlQco2WhXCm3+QDzZL7A866++2X2VdkG3FqEM5lKB4fp9TN8xwBiYv
	pvN4/h8KABLAm25/21M0XlCf9woMjDvLa02SdcnPW9i4rs9X06xMz8BTUeeivYHR9dEP0dZ6UVbsN
	zbQz+qHUG7v/QoNVHH0RAOhBY33Oeab+le4PCslgf8mzOXxEw1TtjP2siay8RURnxhw8rmTcK2tGm
	fncEiHAvf7tI4Jhrimt/lpiStqO4GVCz1spTOrrRaRNHa5oFQ4wFPolupcJRw9UYszEi8pbVe2Qa0
	J0zGZSAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiBc-0000000F7Ep-0OqQ;
	Thu, 24 Dec 2026 12:44:48 +0000
Received: from pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com ([52.13.214.179])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiBZ-0000000F7Da-2OnV;
	Thu, 24 Dec 2026 12:44:46 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1798116285; x=1829652285;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=/iRtVaYoSIIta6rAZnFTnstbkQmUyU5Y/Gi+v/oYHt0=;
  b=f0bPrSVCOpK4xzE2SN+aROqnTA5uuZBoy8QS4Ryno2pTNg+RH9n62YDW
   ReGAcbLdaJ5OdztNoIn/9QXg/Ranli8WNZ36v0qoL8Khi1um/hyskgbJ0
   a+m96MCQFHENl9q9FC1/rjjlUj1kVuxHh8G68nxUO0k5n6UEJh9T9Ihyw
   ljO7y52iGWuJ/twL5ayuH+32ftwo8uBPxwoyP1/yAUO/xEfzUdS0YI4xY
   /tDVMsXigljrWcPQn4HODNFgeeGOgoKOk1UZE430YbHctx626E6825C14
   8C3bRGS3S//Ejpg46eM7JTg9Euyafl7shHOqcQ+8rk3b5aTX+7M+lrUSE
   Q==;
X-CSE-ConnectionGUID: ifpcqU5VSriE73ioNg7D1Q==
X-CSE-MsgGUID: FZ7RW7L6T2qeMP49Gz4oUQ==
X-IronPort-AV: E=Sophos;i="6.29,124,1794873600"; 
   d="scan'208";a="37838664"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 12:44:45 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:8849]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.62.218:2525] with esmtp (Farcaster)
 id c4a3c903-fda8-4754-aaea-cbaab8fa08a3; Thu, 24 Dec 2026 12:44:44 +0000 (UTC)
X-Farcaster-Flow-ID: c4a3c903-fda8-4754-aaea-cbaab8fa08a3
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Thu, 24 Dec 2026 12:44:44 +0000
Received: from dev-dsk-ddinoiu-1a-72ab907a.eu-west-1.amazon.com
 (172.19.107.143) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58; Thu, 24 Dec 2026
 12:44:42 +0000
From: Damian Dinoiu <ddinoiu@amazon.de>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>, Andrew Morton
	<akpm@linux-foundation.org>, Baoquan He <baoquan.he@linux.dev>, "Catalin
 Marinas" <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>
CC: David Woodhouse <dwmw@amazon.co.uk>, Evangelos Petrongonas
	<epetron@amazon.de>, <nh-open-source@amazon.com>,
	<liveupdate@lists.linux.dev>, <kexec@lists.infradead.org>,
	<linux-arm-kernel@lists.infradead.org>
Subject: [RFC PATCH 07/13] arm64: liveupdate: Add the cooperative page
Date: Thu, 24 Dec 2026 12:41:26 +0000
Message-ID: <20261224124132.27270-8-ddinoiu@amazon.de>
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
X-CRM114-CacheID: sfid-20261224_044445_693215_67DF2E37 
X-CRM114-Status: GOOD (  35.90  )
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

After a live update kexec, a CPU that cpu_preserve parked comes back
only through firmware: it leaves its park loop with PSCI CPU_OFF, and
the next kernel starts it again with CPU_ON. Add the arm64 code that
lets the next kernel take such a CPU straight from its park loop
instead.

The CPU waits in its park loop, which runs from preserved text on the
transition page tables. When the next kernel brings the CPU up, it
writes the address of its secondary entry point and a zero argument into
the CPU's mailbox, then the COOP command, and wakes the CPU. The park
loop takes the command, replacing it with RELEASED, and calls
arch_cpu_preserved_enter_kernel(), which switches to an identity map of
the page it runs from, turns the MMU off and branches to the entry
point, the address PSCI CPU_ON would start the CPU at, with the argument
in x0. The next kernel's bringup then goes on as for a CPU that firmware
started.

The code fits in one page of preserved text. The park loop's page tables
map kernel addresses through TTBR1, and turning the MMU off needs the
page at its physical address, which only TTBR0 can map, so
arch_cpu_preserved_coop_prepare() identity-maps the page in a TTBR0 tree
of its own. The tables come from the transition address space, so they
are preserved and freed with it. Before the branch the page resets what
the next kernel's entry code does not: it leaves SME streaming mode when
this kernel uses SME, and drops the TLBs, at EL2 those of stage 2 too,
and the I-cache. The data cache, the GIC CPU interface, the timers and
the PMU stay as the previous kernel left them, as for the CPU that runs
a kexec.

The page enters the next kernel at this kernel's exception level, so it
needs EL2 with VHE or EL1 without EL2, which
arch_cpu_preserved_coop_prepare() checks before anything else. A CPU
that the next kernel does not take this way can come back only through
firmware, which needs PSCI CPU_OFF and AFFINITY_INFO through SMCCC 1.1.
The page costs one page of preserved text and the page tables of its
identity map.

Nothing calls it yet.

Suggested-by: David Woodhouse <dwmw@amazon.co.uk>
Signed-off-by: Damian Dinoiu <ddinoiu@amazon.de>
---
 Documentation/liveupdate/cpu_preservation.rst |  25 ++++
 arch/arm64/include/asm/cpu_preserve.h         |   8 ++
 arch/arm64/kernel/cpu_preserve.c              |  78 +++++++++++
 arch/arm64/kernel/preserve_cpu.S              | 121 ++++++++++++++++++
 include/linux/cpu_preserve.h                  |  28 ++++
 5 files changed, 260 insertions(+)

diff --git a/Documentation/liveupdate/cpu_preservation.rst b/Documentation/liveupdate/cpu_preservation.rst
index a7a534188685c..3235678b499e0 100644
--- a/Documentation/liveupdate/cpu_preservation.rst
+++ b/Documentation/liveupdate/cpu_preservation.rst
@@ -26,6 +26,31 @@ CPU Preservation ABI
 
 .. kernel-doc:: include/linux/kho/abi/cpu.h
 
+Cooperative Entry on arm64
+==========================
+
+With cooperative kexec, the next kernel takes a parked CPU straight from its
+park loop instead of starting it with PSCI CPU_ON.  Only Linux hands a CPU over
+this way, so no firmware enable method describes it.  The CPU enters the
+address that the next kernel wrote into its mailbox, at the exception level the
+boot CPU entered at, in the state below.  That state is close to the one in
+which the CPU that runs a kexec enters the next kernel, not to the one CPU_ON
+leaves.
+
+- The MMU is off at that exception level.  At EL2, HCR_EL2.E2H is set.
+- PSTATE.D, A, I and F are set.
+- The TLBs, at EL2 including the stage 2 entries, and the instruction cache
+  have been invalidated.
+- The data cache has not been cleaned.  Its lines were filled with the caches
+  on and stay coherent, and cache maintenance to the PoC by VA on inner
+  shareable memory acts on every cache in the domain, this CPU's too.
+- The GIC CPU interface is enabled, with ICC_PMR_EL1 at 0xff and
+  ICC_IGRPEN1_EL1 at 1.
+- The CPU is not in SME streaming mode, and ZA is off.
+- The timers and the PMU are as the previous kernel left them.
+- x0 holds the argument the next kernel wrote into the mailbox, which is
+  reserved and zero, and x1 to x3 are zero.
+
 See Also
 ========
 
diff --git a/arch/arm64/include/asm/cpu_preserve.h b/arch/arm64/include/asm/cpu_preserve.h
index 7c7c94f21ccc0..74a4953bec18c 100644
--- a/arch/arm64/include/asm/cpu_preserve.h
+++ b/arch/arm64/include/asm/cpu_preserve.h
@@ -13,6 +13,14 @@
 #define ARCH_CPU_PRESERVED_STACK_ORDER	(THREAD_SIZE_ORDER + 1)
 
 bool arch_cpu_preserved_is_active(void);
+
+/* The cooperative page in preserve_cpu.S and the preserved data it reads. */
+extern char arm64_cpu_preserved_coop_page[];
+extern char arm64_cpu_preserved_coop_tramp[];
+extern u64 arm64_cpu_preserved_coop_ttbr0;
+extern u64 arm64_cpu_preserved_coop_t0sz;
+extern u64 arm64_cpu_preserved_coop_tramp_pa;
+extern u32 arm64_cpu_preserved_coop_sme;
 asmlinkage void __arch_cpu_preserved_dcache_clean(unsigned long start, unsigned long end);
 asmlinkage void arch_cpu_preserved_dcache_clean(unsigned long start, unsigned long end);
 asmlinkage void arch_cpu_preserved_dcache_inval(unsigned long start, unsigned long end);
diff --git a/arch/arm64/kernel/cpu_preserve.c b/arch/arm64/kernel/cpu_preserve.c
index 41d7ef989592a..db25844e65264 100644
--- a/arch/arm64/kernel/cpu_preserve.c
+++ b/arch/arm64/kernel/cpu_preserve.c
@@ -7,6 +7,7 @@
  */
 #include <linux/arm-smccc.h>
 #include <linux/cpu_preserve.h>
+#include <linux/cpufeature.h>
 #include <linux/irqchip/arm-gic-v3.h>
 #include <linux/kexec_handover.h>
 #include <linux/kho/abi/cpu.h>
@@ -375,3 +376,80 @@ void arch_cpu_preserved_wait_dead(int cpu)
 		ops->cpu_kill(cpu);
 }
 
+/*
+ * What the cooperative page in preserve_cpu.S reads before it turns the MMU
+ * off: the TTBR0 and T0SZ of its identity map, the physical address of
+ * arm64_cpu_preserved_coop_tramp in the runtime copy of the preserved
+ * text, and whether this kernel uses SME.
+ */
+u64 arm64_cpu_preserved_coop_ttbr0 __cpu_preserved_data;
+u64 arm64_cpu_preserved_coop_t0sz __cpu_preserved_data;
+u64 arm64_cpu_preserved_coop_tramp_pa __cpu_preserved_data;
+u32 arm64_cpu_preserved_coop_sme __cpu_preserved_data;
+
+/*
+ * The page enters the next kernel at this kernel's exception level, so it
+ * needs EL2 with VHE, or EL1 with no EL2.  A CPU the next kernel does not
+ * take is turned off through PSCI CPU_OFF and AFFINITY_INFO.
+ */
+static bool arm64_cpu_preserved_coop_supported(void)
+{
+	/* A mismatched boot is EL1 with EL2 on some CPUs: refuse it too. */
+	if ((is_hyp_mode_available() || is_hyp_mode_mismatched()) &&
+	    !is_kernel_in_hyp_mode()) {
+		pr_info_once("cpu_preserve: cooperative kexec is not supported here: it needs EL2 with VHE, or EL1 without EL2\n");
+		return false;
+	}
+
+	if (!psci_ops.cpu_off || !psci_ops.affinity_info ||
+	    arm_smccc_1_1_get_conduit() == SMCCC_CONDUIT_NONE) {
+		pr_info_once("cpu_preserve: cooperative kexec is not supported here: it needs PSCI CPU_OFF and AFFINITY_INFO through SMCCC 1.1\n");
+		return false;
+	}
+
+	return true;
+}
+
+/*
+ * Identity-map the page of preserved text that holds the cooperative page, in
+ * the runtime copy at @text_pa, with page tables from @as, so that they are
+ * preserved and freed with it.  The core layer copied that text through the
+ * linear map, and arch_cpu_preserved_setup_buffer() synced the I-cache by the
+ * section addresses; a parked CPU also fetches the page through the identity
+ * map, which an aliasing I-cache keeps apart, so invalidate all of it, as
+ * sync_icache_aliases() does for such a write.  The trampoline keeps running
+ * after it has turned the MMU off, and instruction fetches with the MMU off do
+ * not look in the data cache, so clean the page to the PoC.
+ */
+int arch_cpu_preserved_coop_prepare(struct cpu_preserved_as *as,
+				    phys_addr_t text_pa)
+{
+	struct trans_pgd_info info = {
+		.trans_alloc_page = cpu_preserved_as_alloc_page,
+		.trans_alloc_arg = as,
+	};
+	unsigned long start = (unsigned long)__cpu_preserved_text_start;
+	unsigned long first = (unsigned long)arm64_cpu_preserved_coop_page;
+	phys_addr_t page_pa = text_pa + (first - start);
+	unsigned long page = (unsigned long)phys_to_virt(page_pa);
+	phys_addr_t ttbr0;
+	unsigned long t0sz;
+	int ret;
+
+	if (!arm64_cpu_preserved_coop_supported())
+		return -EOPNOTSUPP;
+
+	ret = trans_pgd_idmap_page(&info, &ttbr0, &t0sz, (void *)page);
+	if (ret)
+		return ret;
+
+	icache_inval_all_pou();
+	dcache_clean_poc(page, page + PAGE_SIZE);
+
+	arm64_cpu_preserved_coop_ttbr0 = ttbr0;
+	arm64_cpu_preserved_coop_t0sz = t0sz;
+	arm64_cpu_preserved_coop_tramp_pa = page_pa +
+		((unsigned long)arm64_cpu_preserved_coop_tramp - first);
+	arm64_cpu_preserved_coop_sme = system_supports_sme();
+	return 0;
+}
diff --git a/arch/arm64/kernel/preserve_cpu.S b/arch/arm64/kernel/preserve_cpu.S
index c7e3cd8133f03..b62f8224733ca 100644
--- a/arch/arm64/kernel/preserve_cpu.S
+++ b/arch/arm64/kernel/preserve_cpu.S
@@ -6,7 +6,10 @@
  * Pasha Tatashin <pasha.tatashin@soleen.com>
  */
 #include <linux/linkage.h>
+#include <asm/asm-offsets.h>
 #include <asm/assembler.h>
+#include <asm/page.h>
+#include <asm/sysreg.h>
 
 	.section .text.cpu_preserved, "ax"
 
@@ -42,3 +45,121 @@ SYM_FUNC_ALIAS(arch_cpu_preserved_dcache_inval, __arch_cpu_preserved_dcache_clea
 EXPORT_SYMBOL(__arch_cpu_preserved_dcache_clean)
 EXPORT_SYMBOL(arch_cpu_preserved_dcache_clean)
 EXPORT_SYMBOL(arch_cpu_preserved_dcache_inval)
+
+/*
+ * arch_cpu_preserved_enter_kernel - Enter the next kernel from the park loop
+ * @x0: Physical address to branch to, the mailbox's entry_pa.
+ * @x1: The argument to pass there in x0, the mailbox's arg.
+ *
+ * The park loop calls this once it has taken the CPU_PRESERVED_COOP command.
+ * It switches to the identity map of this page and branches to @x0 through
+ * arm64_cpu_preserved_coop_tramp, with @x1 in x0.  It does not return.
+ *
+ * It uses no stack and reads only the values that
+ * arch_cpu_preserved_coop_prepare() stored in preserved data.
+ *
+ * The code from arm64_cpu_preserved_coop_page to the end of
+ * arm64_cpu_preserved_coop_tramp runs from one page, which
+ * arch_cpu_preserved_coop_prepare() identity-maps.  The page has a label of
+ * its own, so that its start does not depend on how the entry is declared.
+ */
+	.align	PAGE_SHIFT
+SYM_CODE_START_NOALIGN(arm64_cpu_preserved_coop_page)
+SYM_CODE_END(arm64_cpu_preserved_coop_page)
+SYM_FUNC_START_NOALIGN(arch_cpu_preserved_enter_kernel)
+	mov	x9, x0
+	mov	x14, x1
+	ldr_l	x10, arm64_cpu_preserved_coop_ttbr0
+	ldr_l	x11, arm64_cpu_preserved_coop_t0sz
+	ldr_l	x12, arm64_cpu_preserved_coop_tramp_pa
+	ldr_l	w13, arm64_cpu_preserved_coop_sme, x13
+
+	/*
+	 * Install the identity map of this page in TTBR0 break-before-make, as
+	 * cpu_install_ttbr0() does with the reserved TTBR0: turn TTBR0 walks
+	 * off with TCR.EPD0, drop every TLB entry they may have left, then
+	 * install the map.  At EL2 with HCR_EL2.E2H set, the EL1 register
+	 * names access the EL2 registers.
+	 */
+	mrs	x2, tcr_el1
+	orr	x3, x2, #TCR_EPD0_MASK
+	msr	tcr_el1, x3
+	isb
+	mrs	x1, CurrentEL
+	cmp	x1, #CurrentEL_EL2
+	b.ne	3f
+	tlbi	alle2
+	b	4f
+3:	tlbi	vmalle1
+4:	dsb	nsh
+	isb
+	bic	x2, x2, #TCR_T0SZ_MASK
+	bic	x2, x2, #TCR_EPD0_MASK
+	orr	x2, x2, x11
+	msr	ttbr0_el1, x10
+	msr	tcr_el1, x2
+	isb
+
+	mov	x0, x9
+	mov	x1, x14
+	br	x12
+SYM_FUNC_END(arch_cpu_preserved_enter_kernel)
+
+/*
+ * arm64_cpu_preserved_coop_tramp - Enter a kernel with the MMU off
+ * @x0: Physical address to branch to.
+ * @x1: The argument to pass there in x0.
+ * @w13: Non-zero if this kernel uses SME.
+ *
+ * Runs at its physical address, through the identity map, and enters @x0 as
+ * cpu_soft_restart() enters the next kernel on the CPU that runs the kexec:
+ * MMU off at the current exception level, @x1 in x0, and x1 to x3 zero.
+ * Like cpu_soft_restart(), at EL2 with HCR_EL2.E2H set the EL1 register
+ * names below access the EL2&0 translation regime.  Nothing resets what the
+ * previous kernel left behind, so also leave streaming mode and drop ZA when
+ * this kernel uses SME, and drop every TLB entry and the instruction cache.
+ * At EL2 that includes TLBI ALLE1, for the stage 2 entries of the guests this
+ * CPU ran.
+ *
+ * The data cache is left as it is, as cpu_soft_restart() leaves it for the
+ * CPU that runs the kexec: its lines stay coherent, and the next kernel's
+ * cache maintenance to the PoC by VA reaches them.
+ * Documentation/liveupdate/cpu_preservation.rst describes the state the CPU
+ * enters in.
+ */
+SYM_CODE_START_NOALIGN(arm64_cpu_preserved_coop_tramp)
+	mov	x8, x0
+	mov	x9, x1
+	turn_off_mmu x12
+
+	/*
+	 * Leave streaming mode and turn ZA off when this kernel uses SME.
+	 * SVCR is not part of SPSR, the next kernel's entry code does not
+	 * write it, and this kernel leaves streaming mode only lazily, in
+	 * fpsimd_flush_cpu_state().  A next kernel built without SME has no
+	 * code to leave it.
+	 */
+	cbz	w13, 0f
+	msr_s	SYS_SVCR_SMSTOP_SMZA_EL0, xzr
+0:
+	mrs	x1, CurrentEL
+	cmp	x1, #CurrentEL_EL2
+	b.ne	2f
+	tlbi	alle2
+	tlbi	alle1
+	b	3f
+2:	tlbi	vmalle1
+3:	dsb	nsh
+	ic	iallu
+	dsb	nsh
+	isb
+
+	mov	x0, x9
+	mov	x1, xzr
+	mov	x2, xzr
+	mov	x3, xzr
+	br	x8
+SYM_CODE_END(arm64_cpu_preserved_coop_tramp)
+	.if	(. - arm64_cpu_preserved_coop_page) > PAGE_SIZE
+	.error	"the cooperative page must fit in one page"
+	.endif
diff --git a/include/linux/cpu_preserve.h b/include/linux/cpu_preserve.h
index 7f4c1210159cb..c4ef6e50ee75f 100644
--- a/include/linux/cpu_preserve.h
+++ b/include/linux/cpu_preserve.h
@@ -312,6 +312,34 @@ int cpu_preserved_map_range(phys_addr_t pa, unsigned long va,
 			    size_t size, pgprot_t prot);
 int cpu_preserved_map_buffer(void *va, size_t size);
 
+/**
+ * arch_cpu_preserved_coop_prepare - Let parked CPUs enter the next kernel
+ * @as: Transition address space, to take page table pages from.
+ * @text_pa: Physical address of the runtime copy of the preserved text.
+ *
+ * Called once, when the buffer that parked CPUs run from is set up, with the
+ * address space map lock held.
+ *
+ * Return: 0 on success, -EOPNOTSUPP where a parked CPU cannot enter the next
+ * kernel this way, or another negative errno.
+ */
+int arch_cpu_preserved_coop_prepare(struct cpu_preserved_as *as,
+				    phys_addr_t text_pa);
+
+/**
+ * arch_cpu_preserved_enter_kernel - Enter the next kernel from the park loop
+ * @entry_pa: Physical address to branch to.
+ * @arg: The argument to pass there.
+ *
+ * Called by the park loop once it has replaced %CPU_PRESERVED_COOP with
+ * %CPU_PRESERVED_RELEASED in its mailbox.  Branches to @entry_pa with the MMU
+ * off, as the architecture's kexec leaves the CPU that runs it, passing @arg.
+ *
+ * This function must be placed in the __cpu_preserved_text section.
+ */
+void __noreturn arch_cpu_preserved_enter_kernel(phys_addr_t entry_pa,
+						unsigned long arg);
+
 /**
  * arch_cpu_preserved_hwid - Hardware id of a CPU, as the next kernel sees it
  * @cpu: Logical CPU identifier.
-- 
2.47.3


