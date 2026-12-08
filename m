Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22430606A32D
	for <kexec@archiver.kernel.org>; Tue,  8 Dec 2026 02:51:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ls1ATrxZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=ALOUGaEI;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=beQ9nTCS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=G26wF26zCoqBM5gUaCNlhgr8DimLGxhaHHCpf9JDX+I=; b=ls1ATrxZG5ZWEj
	szTrrthRvJq/JYTWJcR4Bl/KGTPUT1LTkUJ1S0xIi3eYmObgime/yoLHdtrUhS8eGccF0YxtZGgVZ
	KYHIvPXDAcIx+YqHdgxRGczgruFYN3sbzObtVdykvucL4PkldkwW/HI7Ndd57y5QqQ4QQzkfm7Uog
	/aabqv8QJITTgnqSS3qvGhuznfkqagDo/tSbufNxv/5zLEKt9lExLopDSKtmv0cMuMI5bu/PsGSbr
	s6JZ/VV2ZKZC3NT5TdtsRQXB9b1u4/pSNWB+6tBWcAneoXj2YWt2PQmhPi8n0huqfXuQZ99Z4eUIq
	0PeygZ6P06ylldbC5AjQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xalIi-000000082Qa-27Vk;
	Tue, 08 Dec 2026 02:51:32 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xalIe-000000082N4-0FcN
	for kexec@bombadil.infradead.org;
	Tue, 08 Dec 2026 02:51:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=G26wF26zCoqBM5gUaCNlhgr8DimLGxhaHHCpf9JDX+I=; b=ALOUGaEIlurZM7jF4qPF5/br+D
	T3f73qA4h6kBBS1nDHHFQyb4yGNddS88XHpWeMQWREtQ0U9R1aQzYQD8HVgecQUkuoRhhSZC9r/dY
	soSrub2cviaDcB/kY1ITDjThOZsWRLuFImHVm5aHQu+0BKOXLRFZTVSwxujbvn/JHqz1srUWzAbD6
	eGOkR9YadsLLQN5sK9WEdm8VcFICcIltDFmEsVwYaFENVGRZBf++Hx9pDGXq3/5jb29+M0ju0qMSX
	tQxUJ1s6638+tJ/Mx9h1HBIiZ3olqmLKlwL0FigW3pp/vx6bvlQMBy8Xa+eJU6aj4264nS7n2qf1/
	QtmibC6Q==;
Received: from mail-pj2-x0a.google.com ([2607:f8b0:4864:39::a])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xalIZ-0000000H2uj-2HsD
	for kexec@lists.infradead.org;
	Tue, 08 Dec 2026 02:51:26 +0000
Received: by mail-pj2-x0a.google.com with SMTP id 98e67ed59e1d1-3b50fdbb269so664663a91.1
        for <kexec@lists.infradead.org>; Mon, 07 Dec 2026 18:51:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698281; x=1797303081; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G26wF26zCoqBM5gUaCNlhgr8DimLGxhaHHCpf9JDX+I=;
        b=beQ9nTCSnNk1z+3QPWBrI+vALgNnRGeAU4DkkY4zCZck/JJkQBxPbF9Nv12ND2p3Un
         Mmxijr/Hd9V9hso0lxjtAzdgNYEKPZ5+FCBEnIAuENxc+w35iI9mvEp37spKrv5wjAFk
         u2k73Tfz3kyiH88vpDCl10TiePY15bqDNk5RA8ap5LEVJVVGUf2+bAfipokXVIu6pGqf
         JHE/4qNkLe7Pt0cBie4I1+yR6cGMGecZYqkSR0beroWUZt9+CH1vj+jgF/fNn3D1BSC8
         xDWhsCjcJD6ne5kS+HD+Ec3Ls6f6UYsnDR8HGxH/nAEUeXLIyN1Pg137PLix1hSaVyEn
         cR7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698281; x=1797303081;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G26wF26zCoqBM5gUaCNlhgr8DimLGxhaHHCpf9JDX+I=;
        b=NVj1H74RwtLnqPeRwNaSDxZQlKGupWpI41WYcnQdar1nK3DoG7eCBWnQw4TfaNy+8Z
         7K3L1ZPzs3ZScNkJpGSYdDN9StBYV8ucmf+cij8AxqkmRgjEOaRv5vlctuN7WWoHQJKX
         +ffbNvh57X8x2wCKorgVaGX/3/JpJjcyHIWTk8a//fUN7WBE+y+QuGtL035YHUgVifWq
         r2QYV/nSPLtYaO3xoezvzwHsscOsruPI0QITmDTd0mu4fwfM6ODzpPY53gUrF5uSJXeD
         v0ew5W67YZraVHGt3r4VxpwLhMzd+FNoUisqlHeRnu1HCvP+JsmOra3WMATsAd8FfWHh
         LodA==
X-Forwarded-Encrypted: i=1; AL+hErEpdE/OjatWssmYhdt7yc0G7N7dpDVOO0j6SXxc2G6hyg4USIr+pl5wJ6hxs1/dEK1xAqu5Qw==@lists.infradead.org
X-Gm-Message-State: AB4q+uGCJZWPIaKc8V182rmn02cwq/VFH0MdraJC4+sLBOjfRuHR6jm2
	NBMBQXdh7orHkslSUIw6VwpnbVnvz2dFSP+EM1P64tGVd5p3gESYzBfz
X-Gm-Gg: AZFdTZehbq67piRfFuZxyrJiuxSvlTtSMriV8S8lrqGyK/AdApTFix8g8vlfN7XZhRp
	ZP4+PGZDCciy35lwXeUdWt1lHLZEly3aSbenQ9DnKF+GGf4wG8ZpP+zBoNrBsE7jvvlZfVymvOj
	nAq17IwnYQczeO9QfBInbd36+GNL90djUkHKKAAHXTZXibnfFqT84Ci7oltC5Mmf06+cTBaxUA/
	yVCu3F8Rd81Mj03Cy29v8LTg91Glajcu/3GXsbvzHvGML5qqpw52UwBp2jMeCos83CCSnpJl5ud
	AL7sx1FAlH/lA+tbb7SrG+PtO2AjyVHtTKTcHVbSae3isdoheG/tXgGacHLKFe2Fb4XimXd12Ar
	Ylqa0V13QoXAOhqJYSKe3PzvYssD6MT8oNHkDd+kElTyMCLMt/BhvvFGFiV7Yv0tppW1M1ULE8q
	0PRrVowdwXM/prBv3rI9OWK9RZ2Koulptcbus/wQVPFKDbHm+gZagM7ZgB72l4jnXlDDHjt61ij
	w5G+6+Mvo6QsPH7SK3a2cVHjSTJXZXKT0aMmTU5WmJCyyZZ0PkPeLgQhRlEqyBDzNHFU5JAuKcD
	WebMRGaOkyjiN3FdfdcXBQEM4ylHci/yFD374aBarw==
X-Received: by 2002:a17:90b:578e:b0:3a0:516d:9f88 with SMTP id 98e67ed59e1d1-3b5e064cb37mr10708366a91.26.1796698280785;
        Mon, 07 Dec 2026 18:51:20 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f5d9b82sm648721a91.1.2026.12.07.18.51.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:51:20 -0800 (PST)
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
Subject: [PATCH v11 7/8] of: reserved_mem: mark /reserved-memory entries with MEMBLOCK_NODUMP
Date: Tue,  8 Dec 2026 10:49:31 +0800
Message-ID: <20261208024932.2843062-8-chenwandun1@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208024932.2843062-1-chenwandun1@gmail.com>
References: <20261208024932.2843062-1-chenwandun1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_025124_022652_C63FF036 
X-CRM114-Status: GOOD (  14.65  )
X-Spam-Score: 0.1 (/)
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

Mark non-dumpable reserved-memory regions with MEMBLOCK_NODUMP so
kdump can omit them from the vmcore.

The marking is guarded by CONFIG_CRASH_DUMP and either CONFIG_KEXEC_FILE
or CONFIG_CRASH_HOTPLUG, so kernels that do not build or update crash
ELF headers do not pay the cost of splitting memblock.memory entries
at NODUMP boundaries.

Mark the regions from an early initcall, after iomem resource
registration, KASAN initialization, and arm64 pKVM setup have
completed. This addresses the boot-time issues reported in [1].

The main reason to use early_initcall() instead of any other initcalls
is that some drivers' initcalls (e.g. virtio_mem's) can trigger updates
to memblock.memory that may race with fdt_mark_reserve_mem_nodump(),
which does not take a lock. Therefore, run fdt_mark_reserve_mem_nodump()
as early as possible in the initcall sequence.

Link: https://sashiko.dev/#/message/sashiko-outbox-238578%40kernel.org [1]
Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
---
 drivers/of/of_reserved_mem.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/drivers/of/of_reserved_mem.c b/drivers/of/of_reserved_mem.c
index a5cd8c2fffc3..4c1ae270814e 100644
--- a/drivers/of/of_reserved_mem.c
+++ b/drivers/of/of_reserved_mem.c
@@ -610,6 +610,35 @@ static void __init fdt_init_reserved_mem_node(unsigned long node, const char *un
 	reserved_mem_count++;
 }
 
+static int __init fdt_mark_reserve_mem_nodump(void)
+{
+	struct reserved_mem *rmem;
+	int i;
+
+	if (!IS_ENABLED(CONFIG_CRASH_DUMP))
+		return 0;
+
+	if (!IS_ENABLED(CONFIG_KEXEC_FILE) && !IS_ENABLED(CONFIG_CRASH_HOTPLUG))
+		return 0;
+
+	if (reserved_mem_reserve_failed)
+		return 0;
+
+	for (i = 0; i < reserved_mem_count; i++) {
+		rmem = &reserved_mem[i];
+		if (!rmem->size || rmem->dumpable)
+			continue;
+
+		if (PFN_UP(rmem->base) >= PFN_DOWN(rmem->base + rmem->size))
+			continue;
+
+		memblock_mark_nodump(rmem->base, rmem->size);
+	}
+
+	return 0;
+}
+early_initcall(fdt_mark_reserve_mem_nodump);
+
 struct rmem_assigned_device {
 	struct device *dev;
 	struct reserved_mem *rmem;
-- 
2.43.0


