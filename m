Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D8A6606A31A
	for <kexec@archiver.kernel.org>; Thu, 24 Dec 2026 12:42:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OxLqyRhu;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=CQCpuP1D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AFM01VatpCB5fKGPExqIaN3l6yEdByx5Rt41StBM5P0=; b=OxLqyRhuHI+6LQGii8imqAW3Ac
	ZCs0LOEc9eI9oe/8fMi+2S16QsBasQohedgXusy2LbVq3S1C9NrQ3uBKbeWR+x+aDxcoReMx/3oTW
	wLNHw+ymTDi0eWb5QWF6PNUSzNqBnspuP+vLQTx/tcENxZXp6gqI/KEG7kWx/dcRauiOqjSr/d+aW
	gbPj4rX4G5tFV1go202fpt8lk7VRHe8fpWLM6TRhJVv4muebF1WXVHAuJ+UaPB/i82WiMLiR8dU2w
	Y9kVK7HMKkvEiktnZKrWvI9s9M6F87A1tOwDEFDIsIgcg5sfWyAsC/OORQtIL+syWkkBboXboB14z
	iVqeQXmA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgi9M-0000000F65P-3Ub9;
	Thu, 24 Dec 2026 12:42:28 +0000
Received: from pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com ([44.246.77.92])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgi9J-0000000F62Y-0sLO;
	Thu, 24 Dec 2026 12:42:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1798116145; x=1829652145;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=AFM01VatpCB5fKGPExqIaN3l6yEdByx5Rt41StBM5P0=;
  b=CQCpuP1D1AH1RdDjy/wa+CbK836sHiToJAK63s//lur0IBCZuhNcmHXx
   oOAE1RKIOsveg9KVax82FjRR4TAzKAPFqcuFtWoUxt4BOWF+buurOYzdh
   nQqn8PMlw1ksJ8FSy+TEq1VPyzSifABEyIIWWDljD6X6D9a19f8YcXQqy
   dV+6R7M/prH3KLrfnFgEYDFKrRl0N1e6iUryNHiXyHIpRJJWSieO8K+sI
   RDsnsg3Ic1jUQTLi7hHRdzt9PcWBN09zw0eADFmmz4WjF9bYADqe2g+m+
   iNvBlsOsIOCG/qu9vwhNVXnsznwn6S062uzqqLIvzlcM1BsVU2PChD6px
   Q==;
X-CSE-ConnectionGUID: 29FpEdc+R1mN01tCcqCxNg==
X-CSE-MsgGUID: zhIq/rUhTm6+i6qLWIC3Cg==
X-IronPort-AV: E=Sophos;i="6.29,124,1794873600"; 
   d="scan'208";a="37837555"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 12:42:21 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:3821]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.40.20:2525] with esmtp (Farcaster)
 id 6765b5af-6cc9-44fb-8cca-01d8c28e47eb; Thu, 24 Dec 2026 12:42:21 +0000 (UTC)
X-Farcaster-Flow-ID: 6765b5af-6cc9-44fb-8cca-01d8c28e47eb
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Thu, 24 Dec 2026 12:42:20 +0000
Received: from dev-dsk-ddinoiu-1a-72ab907a.eu-west-1.amazon.com
 (172.19.107.143) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58; Thu, 24 Dec 2026
 12:42:18 +0000
From: Damian Dinoiu <ddinoiu@amazon.de>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>, Andrew Morton
	<akpm@linux-foundation.org>, Baoquan He <baoquan.he@linux.dev>, "Catalin
 Marinas" <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>
CC: David Woodhouse <dwmw@amazon.co.uk>, Evangelos Petrongonas
	<epetron@amazon.de>, <nh-open-source@amazon.com>,
	<liveupdate@lists.linux.dev>, <kexec@lists.infradead.org>,
	<linux-arm-kernel@lists.infradead.org>
Subject: [RFC PATCH 01/13] liveupdate: cpu_preserve: Drop an unused include
Date: Thu, 24 Dec 2026 12:41:20 +0000
Message-ID: <20261224124132.27270-2-ddinoiu@amazon.de>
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
X-CRM114-CacheID: sfid-20261224_044225_322784_4C86C40A 
X-CRM114-Status: UNSURE (   9.01  )
X-CRM114-Notice: Please train this message.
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

Drop the include of <linux/kho_block.h> that RFC 14/46 [1] adds to
cpu_preserve.c, as nothing in the file uses it. Commit 9d2b30554d36
("kho: move kho_{block,radix_tree}.h into include/linux/kho/") moved
the header, so the include breaks the build.

Link: https://lore.kernel.org/all/20260920193650.3373435-15-pasha.tatashin@soleen.com/ [1]
Signed-off-by: Damian Dinoiu <ddinoiu@amazon.de>
---
 kernel/liveupdate/cpu_preserve.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/kernel/liveupdate/cpu_preserve.c b/kernel/liveupdate/cpu_preserve.c
index 9a039ba9e912c..74a811ec6ba2f 100644
--- a/kernel/liveupdate/cpu_preserve.c
+++ b/kernel/liveupdate/cpu_preserve.c
@@ -174,7 +174,6 @@
 #include <linux/kexec.h>
 #include <linux/kexec_handover.h>
 #include <linux/kho/abi/cpu.h>
-#include <linux/kho_block.h>
 #include <linux/liveupdate.h>
 #include <linux/mm.h>
 #include <linux/objtool.h>
-- 
2.47.3


