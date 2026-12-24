Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAE84606A31A
	for <kexec@archiver.kernel.org>; Thu, 24 Dec 2026 12:43:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0oJbq/kV;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=nbG2N8By
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tjI/vqMUrVP/xWaYXosbPVEQuzQSr5hru6GnfyDZ82g=; b=0oJbq/kV1O2oOnG3WY7PNi7B0z
	B4XYgl5y9u9bnUeqmibffLhSdRbxrZTUexSo2pqtC2tJZOJ0ifDvLQG6l28h5VUMFjbTvLC5i4z0j
	sjiDSjVHlsUN1et8nDSgsxqHZ9RChXJwwhs5uMbFc6eKj7murcqNxJvnmsesWSTnbX/j5nurdIpzs
	tHzyhy/oPZqVidr7jvWi/LqlOabqWuFg4WUHnFyd2eoaiFnZsuwJ93+ZBfg5IFlNQQRnWeVVzlyS2
	rb2y7eC9h/XAbzyWtyG7k/5PFu3RzfPH2eU1G8eHnJ4OQ4FDs02akGtnfMO4VIyIpT2E42UJIDBqz
	ZZzNosBQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiAe-0000000F6l8-23d5;
	Thu, 24 Dec 2026 12:43:48 +0000
Received: from pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com ([44.245.243.92])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiAa-0000000F6jh-3UwV;
	Thu, 24 Dec 2026 12:43:47 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1798116224; x=1829652224;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=tjI/vqMUrVP/xWaYXosbPVEQuzQSr5hru6GnfyDZ82g=;
  b=nbG2N8By3XBRSSFyQtcPQU0m+oPvocThiZWTUEg1rrdxR1no7mFoemFk
   1BHrxRstQK0qg0nu/hqEwdD4QPOAME9Ndswc8vq3UD4llGlhuvfIYraNT
   gzC/1J7fpVtwYI1qKjN252allP+KJsJWzwqtSI0q736V62J5MYq8Nyb8c
   GG99lxPpwn8IMQSmwUX/PJZFYhLHrdOXWg81hb+DTJSnm+3YO/GElUbaP
   IPUd2F1lI6XekVXDYggRCxlcnFb9QUwKDWG/VXf9GMSoOGF81XlxaYr7K
   NcY8qI9w4dTNalUxGlb/LzYu+erI+Jf6dz6Pvd//tENKhFahY1gyN6jn9
   g==;
X-CSE-ConnectionGUID: OFEihxh/TqqC81/REVN0MQ==
X-CSE-MsgGUID: SlhCnr6QQWC2UTrX0P0Knw==
X-Ironport-Invalid-End-Of-Message: True
X-IronPort-AV: E=Sophos;i="6.29,124,1794873600"; 
   d="scan'208";a="37388643"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 12:43:34 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:21872]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.33.65:2525] with esmtp (Farcaster)
 id 15fa1d21-4a84-4fe3-9b67-d4385f9a47ed; Thu, 24 Dec 2026 12:43:33 +0000 (UTC)
X-Farcaster-Flow-ID: 15fa1d21-4a84-4fe3-9b67-d4385f9a47ed
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Thu, 24 Dec 2026 12:43:33 +0000
Received: from dev-dsk-ddinoiu-1a-72ab907a.eu-west-1.amazon.com
 (172.19.107.143) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58; Thu, 24 Dec 2026
 12:43:31 +0000
From: Damian Dinoiu <ddinoiu@amazon.de>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>, Andrew Morton
	<akpm@linux-foundation.org>, Baoquan He <baoquan.he@linux.dev>, "Catalin
 Marinas" <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>
CC: David Woodhouse <dwmw@amazon.co.uk>, Evangelos Petrongonas
	<epetron@amazon.de>, <nh-open-source@amazon.com>,
	<liveupdate@lists.linux.dev>, <kexec@lists.infradead.org>,
	<linux-arm-kernel@lists.infradead.org>
Subject: [RFC PATCH 04/13] liveupdate: cpu_preserve: Let the park loop report PARKED itself
Date: Thu, 24 Dec 2026 12:41:23 +0000
Message-ID: <20261224124132.27270-5-ddinoiu@amazon.de>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261224124132.27270-1-ddinoiu@amazon.de>
References: <20261224124132.27270-1-ddinoiu@amazon.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC001.ant.amazon.com (10.13.139.241) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_044344_915133_0AA11B57 
X-CRM114-Status: GOOD (  12.88  )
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

A command written to a CPU right after the CPU is preserved can be lost.
The mailbox reads PARKED as soon as the CPU is preserved, and CPU
hotplug treats the CPU as parked while it still runs on its way to its
park loop. The loop then first writes PARKED again, over any command
written in between, for example an attached workload. The workload never
runs, and every later attach fails with -EBUSY until a detach, as the
workload is still recorded. The PARKED stores of cpu_preserve() and of
the park loop, and the attach, come from RFC 17/46 [1].

Write PARKING when a CPU is preserved instead, so that only the loop
reports the CPU PARKED after it is preserved, and a command that needs a
parked CPU, such as an attach, fails with -EBUSY until the CPU is in its
loop. The loop replaces PARKING with PARKED, so that a command written
before it got there is respected.

Link: https://lore.kernel.org/all/20260920193650.3373435-18-pasha.tatashin@soleen.com/ [1]
Signed-off-by: Damian Dinoiu <ddinoiu@amazon.de>
---
 kernel/liveupdate/cpu_preserve.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/kernel/liveupdate/cpu_preserve.c b/kernel/liveupdate/cpu_preserve.c
index a61f54c245c7a..a20e0a1bc8801 100644
--- a/kernel/liveupdate/cpu_preserve.c
+++ b/kernel/liveupdate/cpu_preserve.c
@@ -1088,8 +1088,10 @@ void __cpu_preserved_text cpu_preserved_park_loop(int cpu)
 	if (!ser)
 		return;
 
-	WRITE_ONCE(ser->workload, CPU_PRESERVED_PARKED);
-	cpu_preserved_clean(ser);
+	/* Leaves a command written before the CPU got here in place. */
+	if (cmpxchg(&ser->workload, CPU_PRESERVED_PARKING,
+		    CPU_PRESERVED_PARKED) == CPU_PRESERVED_PARKING)
+		cpu_preserved_clean(ser);
 
 	arch_cpu_preserved_park_init(cpu);
 
@@ -1275,7 +1277,7 @@ static int cpu_preserve(unsigned int cpu)
 
 		ser = &outgoing->pcpus_ser[cpu];
 		pcpu = &outgoing->pcpus[cpu];
-		WRITE_ONCE(ser->workload, CPU_PRESERVED_PARKED);
+		WRITE_ONCE(ser->workload, CPU_PRESERVED_PARKING);
 		ser->caps = 0;
 		ser->hwid = arch_cpu_preserved_hwid(cpu);
 		ser->entry_pa = 0;
-- 
2.47.3


