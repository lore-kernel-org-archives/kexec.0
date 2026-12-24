Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D804606A31A
	for <kexec@archiver.kernel.org>; Thu, 24 Dec 2026 12:44:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZBAZ9P/n;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=VeV9A7lZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6qOpiLrIFomIQprpLSPaoL06Kzeqw7jve+xMCH+HP+8=; b=ZBAZ9P/nXeVxxMMUb7d7Jx+ioE
	ELVaCjnRmtD2VIHqDMeaLFDAy2j/lUNXYUT5UHB1j2p68ucVPNSbXm5QwnHhhJbn3aJDgtkJsRkWV
	AR0Tt7x4UcBFX0tn5YHR+ouzf6T7j35XbJiKqGlRz1sfxk8RbjnpQwOeqR0LcuH7YgyvUE4/cmmCW
	qzaAzHFCwzTZ2L6BaUJRM3Q6/lvRmWeqbCswdew7BtRbTcpet5WG/nTfA91bTR5fmwW5aiF/OIE/A
	43WLMziTJZocmjf/qo8bvfUxLe2UEX0jEegF8sjFkj5Ul/3b/ezL/p+KfJy6HJhyUm+PB8KPlz8DH
	AN/pD6dg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiAu-0000000F6u5-3pqh;
	Thu, 24 Dec 2026 12:44:04 +0000
Received: from pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com ([52.13.214.179])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiAq-0000000F6qr-3jGo;
	Thu, 24 Dec 2026 12:44:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1798116240; x=1829652240;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=6qOpiLrIFomIQprpLSPaoL06Kzeqw7jve+xMCH+HP+8=;
  b=VeV9A7lZnubfvcK82k2bFaD0A3NaqY0c3EZlnryVZ9DlRBighuUnFkQK
   N3s+409HDVO7Mgb3PuVfVMopSIAa4jkS8AVd4rE3IUdE1kN6SxJGkFlu5
   NkVtIm8RP05H1nvZo7Q9LPFCh7Ms6peiD518Hiyhmcmr0GTmISGYjOnO3
   5db/SU+3DAS7i3aGVYva0B/dxz29BfDG360ZlannTji13ZYKMkz+pSyt7
   eKEZZobJy7drz6ruTvwXOwAG9Cap9pSY1JQ7NQMCeMBgHfbDNPeVGoD7u
   eacRvFC+V33Dg+U7NXM7XHlF2+VLYn+m5CHkgb4w/5r97rj/EtH0rH4KR
   g==;
X-CSE-ConnectionGUID: RuisDywtTGOljEuzSRJSEg==
X-CSE-MsgGUID: N1arHimqTvuhrJFgRTyrsA==
X-IronPort-AV: E=Sophos;i="6.29,124,1794873600"; 
   d="scan'208";a="37838609"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 12:43:57 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.182:23090]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.47.108:2525] with esmtp (Farcaster)
 id ca42dda4-f823-4728-891e-3c6fc1343cea; Thu, 24 Dec 2026 12:43:57 +0000 (UTC)
X-Farcaster-Flow-ID: ca42dda4-f823-4728-891e-3c6fc1343cea
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.218) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Thu, 24 Dec 2026 12:43:57 +0000
Received: from dev-dsk-ddinoiu-1a-72ab907a.eu-west-1.amazon.com
 (172.19.107.143) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58; Thu, 24 Dec 2026
 12:43:54 +0000
From: Damian Dinoiu <ddinoiu@amazon.de>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>, Andrew Morton
	<akpm@linux-foundation.org>, Baoquan He <baoquan.he@linux.dev>, "Catalin
 Marinas" <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>
CC: David Woodhouse <dwmw@amazon.co.uk>, Evangelos Petrongonas
	<epetron@amazon.de>, <nh-open-source@amazon.com>,
	<liveupdate@lists.linux.dev>, <kexec@lists.infradead.org>,
	<linux-arm-kernel@lists.infradead.org>
Subject: [RFC PATCH 05/13] arm64: liveupdate: Turn off TTBR0 walks on a parked CPU
Date: Thu, 24 Dec 2026 12:41:24 +0000
Message-ID: <20261224124132.27270-6-ddinoiu@amazon.de>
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
X-CRM114-CacheID: sfid-20261224_044400_973380_E9F2D16B 
X-CRM114-Status: GOOD (  11.12  )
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

arch_cpu_preserved_park_init() of RFC 25/46 [1] writes zero to TTBR0 and
leaves TTBR0 walks enabled. While the CPU is parked, a speculative walk
can then read whatever sits at physical address 0 as a page table and
fill the TLB from it.

Nothing uses TTBR0 while the CPU is parked: the park loop switches only
TTBR1. Set TCR.EPD0 before clearing TTBR0, so that no walk starts from
it, and so that the TLB flush that follows leaves no TTBR0 entry behind.

Link: https://lore.kernel.org/all/20260920193650.3373435-26-pasha.tatashin@soleen.com/ [1]
Signed-off-by: Damian Dinoiu <ddinoiu@amazon.de>
---
 arch/arm64/kernel/cpu_preserve.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/kernel/cpu_preserve.c b/arch/arm64/kernel/cpu_preserve.c
index f1b7e41b003ee..41d7ef989592a 100644
--- a/arch/arm64/kernel/cpu_preserve.c
+++ b/arch/arm64/kernel/cpu_preserve.c
@@ -270,6 +270,13 @@ void __cpu_preserved_text arch_cpu_preserved_park_init(int cpu)
 		pgd_pa = READ_ONCE(arm64_caretaker_pgd_pa);
 	}
 
+	/*
+	 * Nothing uses TTBR0 while the CPU is parked.  Turn its walks off
+	 * before clearing it, so that no speculative walk reads physical
+	 * address 0 as a table and the TLB flush below leaves no TTBR0 entry.
+	 */
+	sysreg_clear_set(tcr_el1, 0, TCR_EPD0_MASK);
+	isb();
 	write_sysreg(0, ttbr0_el1);
 	if (pgd_pa)
 		write_sysreg(pgd_pa, ttbr1_el1);
-- 
2.47.3


