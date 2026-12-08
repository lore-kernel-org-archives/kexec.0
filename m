Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA4C8606A31D
	for <kexec@archiver.kernel.org>; Tue,  8 Dec 2026 02:51:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bIvjbhgG;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E5DRaaPi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dYWYab/i6KswA9jBoR7n0gUVHNmGP1kEM/igKErB1/4=; b=bIvjbhgGjvyTPj
	S5W0beCz2yF8bSO2dOT/+NktAHRxFS66YgmiFIko9TbB0Tsl6MU5JmoZAFMdc5Sfnh3Vr975LSvTt
	6MiJT3dmJ+pxQpxGGwuq35cRLDqglDI31C1S8cawBxQle6L4kNnExQdUcZkzaznl6uofUho7ARlNw
	LmuDa+uPHnBf621FjXplKwuO00UXSXLNfEgThLYqA+949rt6mNdCzJpwhigs4rcV1KnlI0mnKU057
	02GpjQ3Y6aQB6t4AzpsKoEtGMMwmvhCPKCCWFO4bY1pr1Ei47JVO0sjONsDQ7Rktl+2AVesKgiwxl
	9gU59DlgRClaXLBcuYnw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xalIU-000000082CK-1eTP;
	Tue, 08 Dec 2026 02:51:18 +0000
Received: from mail-pj2-x0b.google.com ([2607:f8b0:4864:39::b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xalIK-0000000820i-4Bsy
	for kexec@lists.infradead.org;
	Tue, 08 Dec 2026 02:51:17 +0000
Received: by mail-pj2-x0b.google.com with SMTP id 98e67ed59e1d1-3b3bbd46625so982005a91.1
        for <kexec@lists.infradead.org>; Mon, 07 Dec 2026 18:51:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698268; x=1797303068; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dYWYab/i6KswA9jBoR7n0gUVHNmGP1kEM/igKErB1/4=;
        b=E5DRaaPinGwHAAEqQO6dl1kYLS/nf8RPkytmqAv+kkKdNzsIUG6Y6YIYPSWM2Ff+SR
         WsklDeQN1auiaf8svP42DAHTspfHY3ig5qboPLSsgnf0IIq5F5sc6hNSsr2qt3QaFAoq
         k9XSbLiGSbcKzFi+FkS2+ARkwl05KSTKSbE9X53eX1UHOo3/wssZwf4BESIaHeyAdJOf
         xAoP8Ebgx2to9YEBEr7mTw9VCP3xrxJcShKxqkScpprWXLbfXKs3OzvbQKbu9oZZAT1y
         u2WC0FOuHkyktY6H8F1NHcky7EdIZSFDA22bnaRD9bRvZDOkaEvjS/vuX4YwnjQXZ7dU
         VGMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698268; x=1797303068;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dYWYab/i6KswA9jBoR7n0gUVHNmGP1kEM/igKErB1/4=;
        b=pP8kPeDI4orHOqqC4SBiVGlTmat5nm23fAKJUvxdnVUVv24eJD9GUD52siSZ8ofJ9l
         HS5crBVSmJycElIIPqdcn43ejX2leQvMC/Y9tGM6528iu6ddhvDhfpTqld7jr52ldwvS
         eryvPchl/bezyL9Y5V2+TSShr7D1VDqrSksUgJp3xDL+r8hRvBEpvMsqtfwfAL0gL3eX
         MU2U7dfA11iFghh1IAG2Y9ZHTA+efXNbUsSYvaaCtPBCQSYMCwLieHfXcKuOmHgfhfg6
         lhu8ctnnYkdFLL8Bqr740EnS0s8akgGzjANO6oObhRLJBm9J5e4Nmt5S2G1db5chNd0Y
         u8sg==
X-Forwarded-Encrypted: i=1; AL+hErF+894+uTD18ZqdfrV+D1xAzWAu+zzDl7hl0r8ob7g+8ovW3e09MFhYEhOVHHq0nK1SlKYuSw==@lists.infradead.org
X-Gm-Message-State: AB4q+uG+3HBemlg5Q7lhlL2/w1lMlG4gAMbhXDDDe5cvKIZpoSLcDaUB
	LZMkSQOQJfDm8uF0V/kvZaWKKM1K3V+qT+UvzDeZp230fMZ0eyunwOom+ppVkpIuWcQ=
X-Gm-Gg: AZFdTZf3ctGu40TVlXlPMCnrTVlGssb+i0oWM2M2dADhR9Jp0i9DowNI3brx84OMzTp
	27QTkPmwYU0Y7K34cmM8DyPf/rBInOLrw51SyzELwgzrkdGXojJzeCUzJyncPjpXxTb7S9b56Ch
	zdn8uvnwN6XpLcdTNbVhwoQbbIaB+YLviXZCnP0NJayV7IpKBrL5uFbYr4dvBx+2KuGbJbe6RCe
	zBDU0E8B9vPgLsMFdbVeEEA+0qXLSVIgV9xTXv8BUpcR4Dn1J0u3PAtFKvYqxQpDFHlkwJ4upaH
	BsMGUa38uLl46OQAl5doIFz58FE9VJoWPvwSYsljYtdtdCb4v96AHZgebCgH71rBa52qnHEf19u
	oW8noM4nGQc/0Iz9X059VL4BMscBUqtzINyjJyNg9HUTyW0j0CgHVcvYucRUrhFYI525JPIq2jw
	cvA3nt41Ja5Kam89cSIe2UbUr5Nen228E05Kj3Z9zVz123T2tdYW7caN3l1UHndE/QNRxfunIrT
	8U6zmg4mNK3eWsxWGMAUBiI3M0TmIErFtZFKm1ylN2tyjqtRCxBh7BAa+e+UgjxA4VR+792lsB4
	rkJl1F2gU2Mdq95nf/DoiHrqpYr/AaNUrGd4XlCvpg==
X-Received: by 2002:a17:90a:da83:b0:3b4:a63:d581 with SMTP id 98e67ed59e1d1-3b5e054c1d3mr10564285a91.7.1796698268356;
        Mon, 07 Dec 2026 18:51:08 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f5d9b82sm648721a91.1.2026.12.07.18.50.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:51:07 -0800 (PST)
From: Wandun Chen <chenwandun1@gmail.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	robh@kernel.org,
	baoquan.he@linux.dev,
	rppt@kernel.org,
	m.szyprowski@samsung.com
Cc: catalin.marinas@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	chenhuacai@kernel.org,
	kernel@xen0n.name,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org,
	hpa@zytor.com,
	saravanak@kernel.org,
	akpm@linux-foundation.org,
	pasha.tatashin@soleen.com,
	pratyush@kernel.org,
	ruirui.yang@linux.dev,
	robin.murphy@arm.com,
	ruanjinjie@huawei.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org,
	kexec@lists.infradead.org,
	linux-mm@kvack.org,
	iommu@lists.linux.dev
Subject: [PATCH v11 6/8] of: reserved_mem: add dumpable flag to opt-in vmcore
Date: Tue,  8 Dec 2026 10:49:30 +0800
Message-ID: <20261208024932.2843062-7-chenwandun1@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208024932.2843062-1-chenwandun1@gmail.com>
References: <20261208024932.2843062-1-chenwandun1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_185110_261008_E744C858 
X-CRM114-Status: GOOD (  11.48  )
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wandun Chen <chenwandun@lixiang.com>

Add a 'dumpable' flag to struct reserved_mem to decide whether a
reserved area should be included in the kdump vmcore. Non-dumpable
regions are later marked MEMBLOCK_NODUMP; the filtering itself happens
in memblock, keeping the arch kdump code independent of the DT API.

Most reserved regions are owned by devices and do not contain data
useful for kernel crash analysis, so dumpable default to false.
Reusable CMA regions are different: their pages are handed back to the
buddy allocator and may contain key data for crash analysis, so set
dumpable to true in rmem_cma_setup().

Suggested-by: Rob Herring <robh@kernel.org>
Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
Tested-by: Meijing Zhao <zhaomeijing@lixiang.com>
Acked-by: Marek Szyprowski <m.szyprowski@samsung.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
---
 include/linux/of_reserved_mem.h | 1 +
 kernel/dma/contiguous.c         | 1 +
 2 files changed, 2 insertions(+)

diff --git a/include/linux/of_reserved_mem.h b/include/linux/of_reserved_mem.h
index 7a940d1815b6..caac366bcb66 100644
--- a/include/linux/of_reserved_mem.h
+++ b/include/linux/of_reserved_mem.h
@@ -15,6 +15,7 @@ struct reserved_mem {
 	phys_addr_t			base;
 	phys_addr_t			size;
 	void				*priv;
+	bool				dumpable;
 };
 
 struct reserved_mem_ops {
diff --git a/kernel/dma/contiguous.c b/kernel/dma/contiguous.c
index 865d7cd2f0e1..ff92dfb09649 100644
--- a/kernel/dma/contiguous.c
+++ b/kernel/dma/contiguous.c
@@ -555,6 +555,7 @@ static int __init rmem_cma_setup(unsigned long node, struct reserved_mem *rmem)
 		dma_contiguous_default_area = cma;
 
 	rmem->priv = cma;
+	rmem->dumpable = true;
 
 	pr_info("Reserved memory: created CMA memory pool at %pa, size %ld MiB\n",
 		&rmem->base, (unsigned long)rmem->size / SZ_1M);
-- 
2.43.0


