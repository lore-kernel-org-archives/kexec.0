Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDF89606A31A
	for <kexec@archiver.kernel.org>; Thu, 24 Dec 2026 12:42:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J8t2reSU;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=IbTQn9mD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ObqB+ROYraLSO2jVWGCj+blSSstZY1852y4AFPqzghM=; b=J8t2reSU36HtFj/EBzwTEjS/P6
	XSj8FdX//NaVqxq15NivmJ4mffne1K1cYIfdJxoZLIYwlL+JutBV56U6KmeE7u+hMoeZ8ZfqhhXVk
	O31ANb0IF5I7cuwxPtxTMmP+ZoNZY8FOVwu4Wof4LZ6BBO2tzPnD5G2LB4PcC46bWuQ4kV//R8yDN
	cfVwMEOrqHrSf7u3iR1jPF0DbENDQyD287OLWwrV/xbH28096zTyHwH+p3byedyZ9A2LCFz8Q8kq6
	RkxjDcoHMEkO7LYjKLtkDDVzcZhuv4obIU2VozMqorON11167fLFtxhokZRz8D9xqnqOaX9ND8y2g
	nyaXFRtw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgi9i-0000000F6JS-2dR5;
	Thu, 24 Dec 2026 12:42:50 +0000
Received: from pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com ([52.34.181.151])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgi9e-0000000F6F4-0KBH;
	Thu, 24 Dec 2026 12:42:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1798116166; x=1829652166;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=ObqB+ROYraLSO2jVWGCj+blSSstZY1852y4AFPqzghM=;
  b=IbTQn9mDsv8IW+Ts0ofWdOcM4wE1R8vAPjpvZZ/14bCdmSA/Ma2qXTAA
   eqA9Cc+aLsjoKNcswcj6uNF6aIMH0xqPWcYhfPFYTll/2xVxuck3Utnv2
   PXVFV4BDQQ7VHlAW3YMOOgCUmEMJwSp3b3WM9u3PJ/dHV2gtaYs+cFDIw
   Ou15ikMj+pt7X46RKDmRKVDXq4bHwvy/AA8CHoEXsRtZZ0j+2R99OsV3N
   hSC85XJGPkPP3lp0wVYHY1MF08LrW4mLXEtg60Hq/QQikNP+Ag9Osgfvr
   lpuE0LNHaJ8yJ/Y3oxqM99jv4X9DrYTFDAs2fHXaQVlVV3QjQM9++L9cb
   w==;
X-CSE-ConnectionGUID: oVKjve5KSveVmCWV1KSKfQ==
X-CSE-MsgGUID: ct1F79YZQH+EtJ5JFY1rjg==
X-IronPort-AV: E=Sophos;i="6.29,124,1794873600"; 
   d="scan'208";a="37870424"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 12:42:45 +0000
Received: from EX19MTAUWA002.ant.amazon.com [205.251.233.234:24047]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.17.185:2525] with esmtp (Farcaster)
 id 3865242e-787f-4d13-8c2b-e3ec21d5e0b9; Thu, 24 Dec 2026 12:42:45 +0000 (UTC)
X-Farcaster-Flow-ID: 3865242e-787f-4d13-8c2b-e3ec21d5e0b9
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA002.ant.amazon.com (10.250.64.202) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Thu, 24 Dec 2026 12:42:44 +0000
Received: from dev-dsk-ddinoiu-1a-72ab907a.eu-west-1.amazon.com
 (172.19.107.143) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58; Thu, 24 Dec 2026
 12:42:42 +0000
From: Damian Dinoiu <ddinoiu@amazon.de>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>, Andrew Morton
	<akpm@linux-foundation.org>, Baoquan He <baoquan.he@linux.dev>, "Catalin
 Marinas" <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>
CC: David Woodhouse <dwmw@amazon.co.uk>, Evangelos Petrongonas
	<epetron@amazon.de>, <nh-open-source@amazon.com>,
	<liveupdate@lists.linux.dev>, <kexec@lists.infradead.org>,
	<linux-arm-kernel@lists.infradead.org>
Subject: [RFC PATCH 02/13] liveupdate: cpu_preserve: Drop the On-Core condition on CPU files
Date: Thu, 24 Dec 2026 12:41:21 +0000
Message-ID: <20261224124132.27270-3-ddinoiu@amazon.de>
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
X-CRM114-CacheID: sfid-20261224_044246_164358_E0BEE77F 
X-CRM114-Status: GOOD (  13.27  )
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

Drop the CONFIG_LIVEUPDATE_ONCORE condition that RFC 18/46 [1] puts on
CPU files, as this series does not carry On-Core, the scheduler for
preserved workloads in [2], and the park loop does not need it. With
the condition, LUO finds no handler for a CPU file, and preserving any
CPU fails with -ENOENT.

This exposes three faults of [2] that this series does not fix: an
unpreserve that times out reports success and strands the CPU, an
offline CPU is accepted but never parks, and a reboot that is not a
kexec can free the array a concurrent preserve reads.

Link: https://lore.kernel.org/all/20260920193650.3373435-19-pasha.tatashin@soleen.com/ [1]
Link: https://lore.kernel.org/all/20260920193650.3373435-1-pasha.tatashin@soleen.com/ [2]
Co-developed-by: David Woodhouse <dwmw@amazon.co.uk>
Signed-off-by: David Woodhouse <dwmw@amazon.co.uk>
Signed-off-by: Damian Dinoiu <ddinoiu@amazon.de>
---
 kernel/liveupdate/cpu_preserve.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/liveupdate/cpu_preserve.c b/kernel/liveupdate/cpu_preserve.c
index 74a811ec6ba2f..6d5f32927ce19 100644
--- a/kernel/liveupdate/cpu_preserve.c
+++ b/kernel/liveupdate/cpu_preserve.c
@@ -1534,7 +1534,7 @@ static bool cpu_preserve_can_preserve(struct liveupdate_file_handler *handler,
 {
 	unsigned int cpu;
 
-	return IS_ENABLED(CONFIG_LIVEUPDATE_ONCORE) && file_to_cpu(file, &cpu) == 0;
+	return file_to_cpu(file, &cpu) == 0;
 }
 
 static int cpu_preserve_preserve(struct liveupdate_file_op_args *args)
-- 
2.47.3


