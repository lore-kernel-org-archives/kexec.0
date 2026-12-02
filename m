Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9893A60A262B
	for <kexec@archiver.kernel.org>; Wed,  2 Dec 2026 00:20:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z6AEIbK9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=qslkPZBs;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BPVrFlKe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PiPGvDT3quazREgux8awHme0bPbDZFuaTIzx8BLEyzA=; b=Z6AEIbK9u2hjb1qAmP26MOKOVB
	KM/u8nhm3mr5Qcu1obWRcMBWXn22hr3XtrS8ExFqCkfO43U2ZT3zYH/PY9jETAj0EpChsEQsDFcOI
	hyqYyyhk09NGsWstMGNlfxAySgWIBSY6uIGADdkk1Ud6xy1EWtUkTvOApbpoEYkCFHT6JU/EhlrdM
	Wq7x4gfXKJb+tDoFotDNyHBTEu3Mjt4uvITVXegAVRx6afNxYxuBzlitHryJPsrzGfjYoji4PJm0Q
	JNBEEk7tAXrvAXk8wYnD6KuqTwibp9QFbLmcdje3Q8IGnKXZ/YkY1AGY9E5ANKF0OdnSLeoz3x2Ro
	uOua3Ihg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYY5E-00000009jZv-0yB8;
	Wed, 02 Dec 2026 00:20:28 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYY5C-00000009jVY-12H5
	for kexec@bombadil.infradead.org;
	Wed, 02 Dec 2026 00:20:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Type:Cc:To:From:Subject:
	Message-ID:References:Mime-Version:In-Reply-To:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=PiPGvDT3quazREgux8awHme0bPbDZFuaTIzx8BLEyzA=; b=qslkPZBsD9RLy4bWoZvaPyRMn9
	J4bDsjPzg3tIcHpIRfL7rA3ME65bMfUwbvq3NDTAH20iux2pR+T+mu7rHJVRq84VImZq234k5vp8W
	wJipJGTH2jR0XGh1ZfyoGF/ZERxBDUxmcefEQuBF6RtrkPNCgT+q1tDoVGP2JVvM+a7D8LAB3nXhS
	1DgERclbPBf4Ro6R1e3ZoYGEapgeVftTG5GghozeCeVbOfaAc6v0BKI3m0pF1t9n18gbhc5SMKfb9
	3OYttqm145KrsLS35GDFudmxymcJsYnRHSugRZBwMX7jo416kh0l7A4ELtvaxUFb/Sf+2XfeIc9W6
	TeUbXLoQ==;
Received: from mail-dl1-x1245.google.com ([2607:f8b0:4864:20::1245])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYY58-0000000HByO-40TY
	for kexec@lists.infradead.org;
	Wed, 02 Dec 2026 00:20:25 +0000
Received: by mail-dl1-x1245.google.com with SMTP id a92af1059eb24-1b59be340dbso3786742c88.1
        for <kexec@lists.infradead.org>; Tue, 01 Dec 2026 16:20:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796170818; x=1796775618; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PiPGvDT3quazREgux8awHme0bPbDZFuaTIzx8BLEyzA=;
        b=BPVrFlKevSZZYLNLVvMvLroi0YE56Vf6T1lMfSjVqqgc6/4LYeFe97e/HVh9ZbIPHP
         hKlFy3ZwuF3j5gi1rgvIQEEW0PVmqzigt4NTbPc6QC0/rl7O22CvkK5BY+FNySMVa+rX
         M0uMGHQ4LhqvgWdNPL/BQtFvxu5T/XUq1N2Z2UQoyR2moOFuPI+zzH/AtrQRAAd9OjNO
         tOjxqMuHBSUYCk4IivmvMGvS/S1rYLdGcyIKNB5NUKBBNVqlvFNRxbJaba0esAMeaNgN
         Hl/LPBEV6svf87oiD02dNbc9wxpPZAaB+VnBnk/v1rq7LPAygVJOHEx2rfDgpK+IFQwX
         sLvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170818; x=1796775618;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PiPGvDT3quazREgux8awHme0bPbDZFuaTIzx8BLEyzA=;
        b=2RlOTnAta36ozOfJ8lwsdJlvRr+3gyB3rFfmZU7BDGHh1efyNXsHBvuOBE42Qb4ZBR
         Mmtr8POv7WnJQAlJLF2NQXGPqyDS9A0sHOGeOfms45Y2mMCHXv9xr/ziijRFCiqCG7XZ
         +rUK3K7d40yhz98wA7NwPlIJo2GBgUhLHpeu/9Eg6CATU6FOnN9aLezcQljOxr+hKhUR
         qNeEVW3i9pugcVe+VGUU29WqBuvV3VzvnhFfbMQCAKFsDtWbZmujQ7ThmPfDr+nEXdxu
         Esk7v8f+ggEVOfRi98NlM5scr4hiW880JraEFCyk3KSzUal6HxzQahEV8C8OkbALaNmN
         xU+g==
X-Forwarded-Encrypted: i=1; AL+hErHp6MHilpNF5I9WKuoqYgJZvuWmjZd5b6DGLgDTOfLypaUzgimyCpxwpTIa6Fqd2vDljtoihA==@lists.infradead.org
X-Gm-Message-State: APuU4Z8Ou5ne9zCzqhH4xLDofnjVRYGPwo8Kg6a+//NqNx92upfH12d2
	dnn1F7gRNjnaIGXyuIvGYoEG5/vcHSxMOQCDgPCgue6Ak4SRP8Yiih1gpWvoXrrDDiIAaWFYcy5
	fTtlBQklD+Bn0O0KwHLDivuJ+1Q==
X-Received: from dly27-n1.prod.google.com ([2002:a05:701b:205b:10b0:1ac:f9af:14c])
 (user=suseendranb job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:701b:20ce:20b0:1b5:709f:d57a with SMTP id a92af1059eb24-1b5709fd6e6mr29225854c88.31.1796170817520;
 Tue, 01 Dec 2026 16:20:17 -0800 (PST)
Date: Wed,  2 Dec 2026 00:19:41 +0000
In-Reply-To: <20261202001946.1226273-1-suseendranb@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202001946.1226273-1-suseendranb@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202001946.1226273-7-suseendranb@google.com>
Subject: [RFC PATCH 06/11] dax/hmem: bind extmem platform devices with
 per-region alignment
From: Suseendran Bhaskaran <suseendranb@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
	Dan Williams <djbw@kernel.org>, David Hildenbrand <david@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Alison Schofield <alison.schofield@intel.com>, 
	Andy Lutomirski <luto@kernel.org>, Borislav Petkov <bp@alien8.de>, 
	Catalin Marinas <catalin.marinas@arm.com>, Changyuan Lyu <changyuanl@google.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Dave Jiang <dave.jiang@intel.com>, 
	David Rientjes <rientjes@google.com>, Frank van der Linden <fvdl@google.com>, "H. Peter Anvin" <hpa@zytor.com>, 
	Ingo Molnar <mingo@redhat.com>, Ira Weiny <iweiny@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	"Liam R. Howlett" <liam@infradead.org>, Mark Rutland <mark.rutland@arm.com>, 
	Michal Hocko <mhocko@suse.com>, Oscar Salvador <osalvador@suse.de>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Peter Zijlstra <peterz@infradead.org>, 
	Pratyush Yadav <pratyush@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Thomas Gleixner <tglx@kernel.org>, 
	Vishal Verma <vishal.l.verma@intel.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Will Deacon <will@kernel.org>, kexec@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-cxl@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	nvdimm@lists.linux.dev, x86@kernel.org, 
	Suseendran Bhaskaran <suseendranb@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_002023_031194_907A6B97 
X-CRM114-Status: GOOD (  20.22  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-26.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

dax_hmem_probe() only matches "hmem" platform devices, hardcodes PMD_SIZE
alignment, and defaults to IORESOURCE_DAX_KMEM (unless region_idle is
set), without checking device identity or a non-NULL platform_data
pointer.

Boot memory carveouts published as "extmem" platform devices need a
default driver match without hardcoding "hmem" inside mm/, need PUD_SIZE
alignment (1 GiB on x86_64) when carved on PUD boundaries, and must
default to device_dax (flags = 0) instead of routing to dax_kmem (where
onlining into System RAM would overwrite memory preserved across Kexec
HandOver).

Allow CONFIG_DEV_DAX_HMEM with CONFIG_EXTMEM (using set_dev_node() for
!CONFIG_NUMA builds), match both "hmem" and "extmem" via
platform_device_id, honor mri->align in dax_hmem_probe() while keeping
PMD_SIZE and default IORESOURCE_DAX_KMEM (when !region_idle) for EFI Soft
Reserved devices, and reject driver_override binds from unrelated
platform devices.

Signed-off-by: Suseendran Bhaskaran <suseendranb@google.com>
---
 .../admin-guide/kernel-parameters.txt         |  6 ++++-
 drivers/dax/Kconfig                           |  2 +-
 drivers/dax/hmem/hmem.c                       | 27 +++++++++++++------
 3 files changed, 25 insertions(+), 10 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index c20667240080..e75b35d9a66b 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -1700,7 +1700,11 @@ Kernel parameters
 			struct page allocation, unmap them from the kernel
 			direct/linear map, and expose them as "extmem" platform
 			devices (up to 8 contiguous ranges per node and 64
-			regions total).
+			regions total). When CONFIG_DEV_DAX_HMEM is enabled,
+			dax_hmem matches "extmem" devices by default, exposing
+			device_dax instances at PUD or PMD alignment (configurable
+			via daxctl, or left idle at boot with
+			dax_hmem.region_idle=1).
 			<align> defaults to and must be at least the sparsemem
 			section size (128 MiB on 4K/16K pages, 512 MiB on 64K
 			pages), and <size> must be a multiple of <align>.
diff --git a/drivers/dax/Kconfig b/drivers/dax/Kconfig
index 602f9a0839a9..834208398f4f 100644
--- a/drivers/dax/Kconfig
+++ b/drivers/dax/Kconfig
@@ -29,7 +29,7 @@ config DEV_DAX_PMEM
 
 config DEV_DAX_HMEM
 	tristate "HMEM DAX: direct access to 'specific purpose' memory"
-	depends on EFI_SOFT_RESERVE
+	depends on EFI_SOFT_RESERVE || EXTMEM
 	select NUMA_KEEP_MEMINFO if NUMA_MEMBLKS
 	default DEV_DAX
 	depends on CXL_ACPI || !CXL_ACPI
diff --git a/drivers/dax/hmem/hmem.c b/drivers/dax/hmem/hmem.c
index af21f66bf872..e82ffbadfe20 100644
--- a/drivers/dax/hmem/hmem.c
+++ b/drivers/dax/hmem/hmem.c
@@ -1,7 +1,9 @@
 // SPDX-License-Identifier: GPL-2.0
 #include <linux/platform_device.h>
+#include <linux/mod_devicetable.h>
 #include <linux/memregion.h>
 #include <linux/module.h>
+#include <linux/string.h>
 #include <linux/dax.h>
 #include "../../cxl/cxl.h"
 #include "../bus.h"
@@ -11,24 +13,25 @@ module_param_named(region_idle, region_idle, bool, 0644);
 
 static int dax_hmem_probe(struct platform_device *pdev)
 {
-	unsigned long flags = IORESOURCE_DAX_KMEM;
 	struct device *dev = &pdev->dev;
+	struct memregion_info *mri = dev->platform_data;
+	bool is_hmem = strcmp(pdev->name, "hmem") == 0;
 	struct dax_region *dax_region;
-	struct memregion_info *mri;
 	struct dev_dax_data data;
 
+	if ((!is_hmem && strcmp(pdev->name, "extmem") != 0) || !mri)
+		return -EINVAL;
+
 	/*
 	 * @region_idle == true indicates that an administrative agent
 	 * wants to manipulate the range partitioning before the devices
 	 * are created, so do not send them to the dax_kmem driver by
 	 * default.
 	 */
-	if (region_idle)
-		flags = 0;
-
-	mri = dev->platform_data;
 	dax_region = alloc_dax_region(dev, pdev->id, &mri->range,
-				      mri->target_node, PMD_SIZE, flags);
+				      mri->target_node, mri->align ?: PMD_SIZE,
+				      is_hmem && !region_idle ?
+				      IORESOURCE_DAX_KMEM : 0);
 	if (!dax_region)
 		return -ENOMEM;
 
@@ -42,8 +45,16 @@ static int dax_hmem_probe(struct platform_device *pdev)
 	return PTR_ERR_OR_ZERO(devm_create_dev_dax(&data));
 }
 
+static const struct platform_device_id dax_hmem_ids[] = {
+	{ "hmem" },
+	{ "extmem" },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, dax_hmem_ids);
+
 static struct platform_driver dax_hmem_driver = {
 	.probe = dax_hmem_probe,
+	.id_table = dax_hmem_ids,
 	.driver = {
 		.name = "hmem",
 	},
@@ -97,7 +108,7 @@ static int __hmem_register_device(struct device *host, int target_nid,
 	}
 
 	pdev->dev.parent = host;
-	pdev->dev.numa_node = numa_map_to_online_node(target_nid);
+	set_dev_node(&pdev->dev, numa_map_to_online_node(target_nid));
 	info = (struct memregion_info) {
 		.target_node = target_nid,
 		.range = {

