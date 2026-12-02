Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12CC960A3803
	for <kexec@archiver.kernel.org>; Wed,  2 Dec 2026 00:20:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u9Oajbnn;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mT2600Hh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4+30iyl4mLO4DQ+DvO7qM/KmVRjgolAkbYMXOQY9MCU=; b=u9OajbnnGJBYZGE6clHfbqhMl+
	4p7XIRS9dY40O+aM8OOUi39TddBtMK5b16wD6MhZtfAUKqV/aqOkhVRE4Ee4QFc5QKsjEDfyXbyZP
	7Xn8Jkqncm38IYCE+W606RLRJV/dFBLvmcioJrIO1eOTtMhmHCa91rO3uJ/Rdpux2DCBJjOidUG/U
	D969v1tT3TiKYGBZHSqujYpbcSqrS4SOyKs+Kn3boNVMKuE5fVK8BzVS4EmJjmh1g8inWPftY0jeI
	GFVBn1MNsw3Zy1kovMXTd+BYMyC6wx1AIXcc7U+fTddHkDwNyKCaBGpANYjE7KfXg4Q/YXHSL8c/B
	0z4hcrSA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYY5F-00000009jci-3BJy;
	Wed, 02 Dec 2026 00:20:29 +0000
Received: from mail-pl1-x648.google.com ([2607:f8b0:4864:20::648])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYY5C-00000009jVb-2JfH
	for kexec@lists.infradead.org;
	Wed, 02 Dec 2026 00:20:27 +0000
Received: by mail-pl1-x648.google.com with SMTP id d9443c01a7336-2f053f95aadso111979605ad.2
        for <kexec@lists.infradead.org>; Tue, 01 Dec 2026 16:20:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796170825; x=1796775625; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4+30iyl4mLO4DQ+DvO7qM/KmVRjgolAkbYMXOQY9MCU=;
        b=mT2600Hh0fAVgQ5ZH5Afc7oV7+AFzr/g5jZE1xq+uilEqd1gAUf4TLrBPSBz0iV5Dq
         j1ijhh6QakTgJR9tI9rs+coZe6lvMn3TVw8IWMymHDnEA/Gv0La6rWD2F3742ggI/PZS
         UETMcGOfkc3oF7j6HqQGtWxXAHoLGyJWYLmgLuIKxFvB226VmalescRotLFsb6ESqolV
         w8NRLYDGQYdVnPohchqj2/uu4KbrFMnlxdWxake+FEVRLrkLFFcnC+PH1JUkQl2ienmU
         VA1mq2GK55szMasO0k/A2yjKB7fn7XbC++Qey10HG9fDPxYnVNM5nAs5ibOqwcl4m41O
         p1nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170825; x=1796775625;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4+30iyl4mLO4DQ+DvO7qM/KmVRjgolAkbYMXOQY9MCU=;
        b=Fbh9mozuLrZX/dJqbpqXgQX3pWC+6OHXf7wyahV7heQnhUvhHGprCX1pE+tkUKejtn
         zQ/a3wNmYjGiliGn1S1NjpvBkyIGDjEjZJNyCGwAk8HBX0BfWrjL8Us8QB6CTCtA4rUu
         vdWXVZVn/5F/PKFsoJovcOIvNrjffcA2DKzLasqowlOTJcKRk72+BfmAhM9grPLuKhZh
         IRmLVDIr1gphPzfX6rUc7c0xwVlISnuGb5O6fOoBDO5c0n+3AwguO2Aa4PtbVm05KH6U
         Y+IVsj/VFnEpKkjDCgNfJ9TayOXVHnfVr+/KLYCTFwSgBqCXS+cbxVx7i5a31U5aMyGQ
         wmUg==
X-Forwarded-Encrypted: i=1; AL+hErHmf4caqGQ8lOEF9WfObsPsVijsGvnLRzWNXmKUoim0pKrUJCRIFTV5TQnyzbwodpdNX2sbWQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z/MNpY/cAF9evbtjxVVldFmIgH7IF678ww5SGGikFyovbXSOOrq
	GscdneFzVBll6SUk0OaKxtOYC3nJDkqEptUaTSRY9ENXYfmL3X1kziquZME1Jt5zkaJA04A0wNa
	S2CCBTmbAiOBrlSEXQsAeaPaKBQ==
X-Received: from pgcjt8-n2.prod.google.com ([2002:a05:6a02:8b08:20b0:cdb:4f65:709a])
 (user=suseendranb job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:24b:b0:2e9:9bac:2e90 with SMTP id d9443c01a7336-2f03f1aa1d0mr344405095ad.65.1796170824809;
 Tue, 01 Dec 2026 16:20:24 -0800 (PST)
Date: Wed,  2 Dec 2026 00:19:44 +0000
In-Reply-To: <20261202001946.1226273-1-suseendranb@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202001946.1226273-1-suseendranb@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202001946.1226273-10-suseendranb@google.com>
Subject: [RFC PATCH 09/11] nvdimm/ramdax: support binding extmem platform devices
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
X-CRM114-CacheID: sfid-20261201_162026_619836_8F83A10E 
X-CRM114-Status: GOOD (  22.50  )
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

Block-backed fsdax filesystems (such as XFS or ext4 mounted with -o dax)
need /dev/pmemX block devices on the libnvdimm bus rather than character
drivers/dax devices.

Allow CONFIG_RAMDAX when CONFIG_EXTMEM is enabled (including x86_64
configs without X86_PMEM_LEGACY or OF) and match "extmem" platform
devices via driver_override alongside OF pmem-region and e820_pmem (also
enabling ACPI arm64 hosts), registering each IORESOURCE_MEM range as a
labeled NVDIMM DIMM.

Signed-off-by: Suseendran Bhaskaran <suseendranb@google.com>
---
 Documentation/admin-guide/kernel-parameters.txt |  4 +++-
 drivers/nvdimm/Kconfig                          | 14 +++++++-------
 drivers/nvdimm/ramdax.c                         |  7 ++++---
 3 files changed, 14 insertions(+), 11 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index e75b35d9a66b..d25265bb0095 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -1704,7 +1704,9 @@ Kernel parameters
 			dax_hmem matches "extmem" devices by default, exposing
 			device_dax instances at PUD or PMD alignment (configurable
 			via daxctl, or left idle at boot with
-			dax_hmem.region_idle=1).
+			dax_hmem.region_idle=1). Regions can also be bound to the
+			ramdax driver via driver_override to expose libnvdimm
+			/dev/pmemX block devices for fsdax filesystems.
 			<align> defaults to and must be at least the sparsemem
 			section size (128 MiB on 4K/16K pages, 512 MiB on 64K
 			pages), and <size> must be a multiple of <align>.
diff --git a/drivers/nvdimm/Kconfig b/drivers/nvdimm/Kconfig
index 33d83623bfc0..2a094ed1dba0 100644
--- a/drivers/nvdimm/Kconfig
+++ b/drivers/nvdimm/Kconfig
@@ -99,21 +99,21 @@ config OF_PMEM
 
 config RAMDAX
 	tristate "Support persistent memory interfaces on RAM carveouts"
-	depends on X86_PMEM_LEGACY || OF || COMPILE_TEST
+	depends on X86_PMEM_LEGACY || OF || EXTMEM || COMPILE_TEST
 	select NUMA_KEEP_MEMINFO if NUMA_MEMBLKS
 	default LIBNVDIMM
 	help
 	  Allows creation of DAX devices on RAM carveouts.
 
 	  Memory ranges that are manually specified by the
-	  'memmap=nn[KMG]!ss[KMG]' kernel command line or defined by dummy
-	  pmem-region device tree nodes would be managed by this driver as DIMM
-	  devices with support for dynamic layout of namespaces.
-	  The driver steals 128K in the end of the memmap range for the
+	  'memmap=nn[KMG]!ss[KMG]' or 'extmem=' kernel command line or defined
+	  by dummy pmem-region device tree nodes would be managed by this driver
+	  as DIMM devices with support for dynamic layout of namespaces.
+	  The driver steals 128K in the end of the range for the
 	  namespace management. This allows supporting up to 509 namespaces
 	  (see 'ndctl create-namespace --help').
-	  The driver should be force bound to e820_pmem or pmem-region platform
-	  devices using 'driver_override' device attribute.
+	  The driver should be force bound to e820_pmem, extmem, or pmem-region
+	  platform devices using 'driver_override' device attribute.
 
 	  Select N if unsure.
 
diff --git a/drivers/nvdimm/ramdax.c b/drivers/nvdimm/ramdax.c
index 4efffc3ee5a0..4fb90e8cc018 100644
--- a/drivers/nvdimm/ramdax.c
+++ b/drivers/nvdimm/ramdax.c
@@ -206,7 +206,8 @@ static int ramdax_probe(struct platform_device *pdev)
 	if (np) {
 		if (!of_match_node(ramdax_of_matches, np))
 			return -ENODEV;
-	} else if (strcmp(pdev->name, "e820_pmem") != 0) {
+	} else if (strcmp(pdev->name, "extmem") != 0 &&
+		   strcmp(pdev->name, "e820_pmem") != 0) {
 		return -ENODEV;
 	}
 
@@ -224,7 +225,7 @@ static int ramdax_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, nvdimm_bus);
 
-	if (np) {
+	if (np || strcmp(pdev->name, "extmem") == 0) {
 		for (unsigned int i = 0; i < pdev->num_resources; i++) {
 			if (resource_type(&pdev->resource[i]) != IORESOURCE_MEM)
 				continue;
@@ -253,6 +254,6 @@ static struct platform_driver ramdax_driver = {
 
 module_platform_driver(ramdax_driver);
 
-MODULE_DESCRIPTION("NVDIMM support for e820 type-12 memory and OF pmem-region");
+MODULE_DESCRIPTION("NVDIMM support for e820 type-12, OF pmem-region, and extmem");
 MODULE_LICENSE("GPL");
 MODULE_AUTHOR("Microsoft Corporation");

