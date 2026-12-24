Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E41D606A31A
	for <kexec@archiver.kernel.org>; Thu, 24 Dec 2026 12:44:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Wx4A0cAs;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=ANJOuSGl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NKNqVR09S+M725OTtYhdEll41x8VSYG8OA6+YoEUY0E=; b=Wx4A0cAsnXZ/YVvf7K8PW3F7FH
	vHxt5L7aymuZOCzKarAyltUjKMJ3p4Tz7YWVeyH2gEO3kTjT0/50SS/FV1A+6mVjJgIWUwIaQqtvG
	4HLV3ZGZlz25ub5qYdpRDAfdOQQumkT0lzlzN2Ix90tdTKZe5K3P62hSETUP4dRwPnOPNwGSMj9eS
	PZ794NaJPlB8hII7hhsrsbeFzBtKi41EklnJaGDdFQ54bqZRY/XAcASFF9sNs7lDBU+mmw8rDoFod
	47q/mm+TIAVc0ElYfNOlbzjeueft9DooYk7VtKPPHqVD9uZpBhrh8sCoU4ovdzru4Osn7uj2WWrqc
	pIK6vogA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiBJ-0000000F764-3IMB;
	Thu, 24 Dec 2026 12:44:29 +0000
Received: from pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com ([35.83.148.184])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiBD-0000000F74F-4BHc;
	Thu, 24 Dec 2026 12:44:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1798116264; x=1829652264;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=NKNqVR09S+M725OTtYhdEll41x8VSYG8OA6+YoEUY0E=;
  b=ANJOuSGldbXZJsVluogzxQOZUL6x2T1Ctb7y2MRSeylAG0siMs3RZzZk
   GF+vnLfPoUPu5HwZCFt+1zpKFpr4XOjtwp6eTNwNyalvAlhsS9BjoPC8n
   TsxVqU9JWOgIYfXNDGoZxW/Gtaz780vNu5vGq/rUpl8DPqpeMVL5wg+TR
   yBWvKTYt54me2NP+F+pLTMrjfhQzwrDCM64GuO9J3D9zg9bo2rec25hmm
   QStlTdZFHS5ghD59lQtu4AEBnPxx0GpIh2cdkUo6iJ5TcVn2AXBlX33s0
   FtEcomqG9kw7KxfpKCS8qaf4iRZp3+fQNl8clJmr5Og7nSh85gNZgpRs1
   g==;
X-CSE-ConnectionGUID: 4SNUineyTdyvpxnAgBXBJQ==
X-CSE-MsgGUID: ScOds71PToyk2szVGgDo0w==
X-IronPort-AV: E=Sophos;i="6.29,124,1794873600"; 
   d="scan'208";a="37670000"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 12:44:20 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.105:6682]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.33.65:2525] with esmtp (Farcaster)
 id 2b1a7af5-f222-4f2f-a894-8cf12ec0eb63; Thu, 24 Dec 2026 12:44:20 +0000 (UTC)
X-Farcaster-Flow-ID: 2b1a7af5-f222-4f2f-a894-8cf12ec0eb63
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Thu, 24 Dec 2026 12:44:20 +0000
Received: from dev-dsk-ddinoiu-1a-72ab907a.eu-west-1.amazon.com
 (172.19.107.143) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58; Thu, 24 Dec 2026
 12:44:18 +0000
From: Damian Dinoiu <ddinoiu@amazon.de>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>, Andrew Morton
	<akpm@linux-foundation.org>, Baoquan He <baoquan.he@linux.dev>, "Catalin
 Marinas" <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>
CC: David Woodhouse <dwmw@amazon.co.uk>, Evangelos Petrongonas
	<epetron@amazon.de>, <nh-open-source@amazon.com>,
	<liveupdate@lists.linux.dev>, <kexec@lists.infradead.org>,
	<linux-arm-kernel@lists.infradead.org>
Subject: [RFC PATCH 06/13] arm64: Move turn_off_mmu into assembler.h
Date: Thu, 24 Dec 2026 12:41:25 +0000
Message-ID: <20261224124132.27270-7-ddinoiu@amazon.de>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261224124132.27270-1-ddinoiu@amazon.de>
References: <20261224124132.27270-1-ddinoiu@amazon.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA004.ant.amazon.com (10.13.139.19) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_044424_082122_9AB1FFBA 
X-CRM114-Status: GOOD (  11.53  )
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

The kexec relocation code turns the MMU off with the turn_off_mmu macro
of relocate_kernel.S, and cpu_soft_restart() open-codes the same four
instructions. Move the macro into asm/assembler.h, drop its unused
second argument, and use it in cpu_soft_restart() too, so that the code
that turns the MMU off to enter a kernel has one sequence.

Signed-off-by: Damian Dinoiu <ddinoiu@amazon.de>
---
 arch/arm64/include/asm/assembler.h  | 12 ++++++++++++
 arch/arm64/kernel/cpu-reset.S       |  5 +----
 arch/arm64/kernel/relocate_kernel.S |  9 +--------
 3 files changed, 14 insertions(+), 12 deletions(-)

diff --git a/arch/arm64/include/asm/assembler.h b/arch/arm64/include/asm/assembler.h
index 020670814bda6..b0f451492b528 100644
--- a/arch/arm64/include/asm/assembler.h
+++ b/arch/arm64/include/asm/assembler.h
@@ -643,6 +643,18 @@ alternative_else_nop_endif
 #endif
 	.endm
 
+	/*
+	 * Turn the MMU off at the current exception level, clobbering @tmp.
+	 * With HCR_EL2.E2H set, sctlr_el1 accesses SCTLR_EL2 and turns off
+	 * the EL2&0 translation regime.
+	 */
+	.macro	turn_off_mmu, tmp
+	mov_q	\tmp, INIT_SCTLR_EL1_MMU_OFF
+	pre_disable_mmu_workaround
+	msr	sctlr_el1, \tmp
+	isb
+	.endm
+
 	/*
 	 * frame_push - Push @regcount callee saved registers to the stack,
 	 *              starting at x19, as well as x29/x30, and set x29 to
diff --git a/arch/arm64/kernel/cpu-reset.S b/arch/arm64/kernel/cpu-reset.S
index c87445dde6745..45958e74d75cd 100644
--- a/arch/arm64/kernel/cpu-reset.S
+++ b/arch/arm64/kernel/cpu-reset.S
@@ -30,14 +30,11 @@
  * flat identity mapping.
  */
 SYM_TYPED_FUNC_START(cpu_soft_restart)
-	mov_q	x12, INIT_SCTLR_EL1_MMU_OFF
-	pre_disable_mmu_workaround
 	/*
 	 * either disable EL1&0 translation regime or disable EL2&0 translation
 	 * regime if HCR_EL2.E2H == 1
 	 */
-	msr	sctlr_el1, x12
-	isb
+	turn_off_mmu x12
 
 	cbz	x0, 1f				// el2_switch?
 	mov	x0, #HVC_SOFT_RESTART
diff --git a/arch/arm64/kernel/relocate_kernel.S b/arch/arm64/kernel/relocate_kernel.S
index 064db5856bba3..055efb4669ccd 100644
--- a/arch/arm64/kernel/relocate_kernel.S
+++ b/arch/arm64/kernel/relocate_kernel.S
@@ -18,13 +18,6 @@
 #include <asm/sysreg.h>
 #include <asm/virt.h>
 
-.macro turn_off_mmu tmp1, tmp2
-	mov_q   \tmp1, INIT_SCTLR_EL1_MMU_OFF
-	pre_disable_mmu_workaround
-	msr	sctlr_el1, \tmp1
-	isb
-.endm
-
 .section    ".kexec_relocate.text", "ax"
 /*
  * arm64_relocate_new_kernel - Put a 2nd stage image in place and boot it.
@@ -85,7 +78,7 @@ SYM_TYPED_FUNC_START(arm64_relocate_new_kernel)
 	ic	iallu
 	dsb	nsh
 	isb
-	turn_off_mmu x12, x13
+	turn_off_mmu x12
 
 	/* Start new image. */
 	cbz	x27, .Lel1
-- 
2.47.3


