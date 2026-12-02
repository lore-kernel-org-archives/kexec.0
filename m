Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3188A606A31A
	for <kexec@archiver.kernel.org>; Wed,  2 Dec 2026 00:27:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nEu/CcLY;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SzOeBO6N
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OOTR7VVik+8d3AWLEzzmeQhvJPXVL7UuzYPEGX1b5Kg=; b=nEu/CcLYdQMRcY+epO8JLYARKm
	gF4jY54klhGHSE/Sv/duOATIr3JX/+mJa504B5daWJKp2ZqVWXNc+uBOJGJRH9igerdfuDQNg0Em3
	xfXboazkSYKp1sCL+wjs9CdoQLWN35hVqOjeftlUKUrRYOYL1dGLcghuhs6YbFo4nt4W+EWV/pyRi
	ZytRFBZL73KYqiaHldt2auY7NTX8jXE1KENHLORAY/9rMhHhtxLLSKmkfRiDTGruNiGfq42MAQbUa
	SC6JM0nAThqEGJgBXwGfZP22d8oLjFyUdHecpESuB1Ya7DAXymf8/xCn/Q6q8UyvlfDx/P8JD9dot
	oOnjQLXw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYC7-00000009l2E-3MDC;
	Wed, 02 Dec 2026 00:27:35 +0000
Received: from mail-oo1-xc46.google.com ([2607:f8b0:4864:20::c46])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYC5-00000009l1U-0Lq4
	for kexec@lists.infradead.org;
	Wed, 02 Dec 2026 00:27:34 +0000
Received: by mail-oo1-xc46.google.com with SMTP id 006d021491bc7-6f538c3453fso10723258eaf.1
        for <kexec@lists.infradead.org>; Tue, 01 Dec 2026 16:27:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796171251; x=1796776051; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OOTR7VVik+8d3AWLEzzmeQhvJPXVL7UuzYPEGX1b5Kg=;
        b=SzOeBO6NP/B8tBv/GSG7cewzOid8TzvD7FvI0vgRARcP9gM99dW53svpRZAVyFOmPz
         oxng1Y9TkoR2+uRnaYA2ryfWm4YfGOwLeUjcSv4FxQ8+l4rOH9ljre4lJhM0nZP+GzEM
         Qv1Z+3P4VDOjkhHVWWfsroSUyIGcsfqOqkVO18jcUXX4Vz2/NiPLraDwo3/Xn3mimcoA
         Sw6i8ptFBgXilVMuFYHJrb3f4bRcQLNolZE0che9mYxKp5OEmGMt3ltzpFu8UbBoul3Q
         GnVXwOh4+y/ggF/JxRs3aZd7KlfNBHHlfCU4CbTDc52Wf5SKLEA0Da0+LKw6unbw5K4z
         b7Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796171251; x=1796776051;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OOTR7VVik+8d3AWLEzzmeQhvJPXVL7UuzYPEGX1b5Kg=;
        b=KsEpEKneHVX+8sKEQBwKuPlgjk6G+Ys+YMwW1HV/ZTxC5wOTdD46OVIL7k+lrjZaGQ
         jVaPyo2JmUM3WPk5P4hQShO5fAEcoeN/zCX1auFRMYJE8bmBXT/0wiBHNCp2RkbZ2x3o
         YMRzYCZ1PTlBAFrAE2jXKpIeV4K/s1A03F9HGt1ZsRw2Yn4eQuRbay8FhnxHL/+R45FL
         /q2zYCump7+Zd6ysB7niy3KNI9cAN0jp21+UU9Z0vWTObTjqSEbBxyYQmQIa99u/ATf1
         a0zgrhSM2DkDJSSYIOkadpqBkXqds0qI0nHLcGMiLxIopOEHvq5yocEqiqPoVJxZR4h0
         ip7w==
X-Forwarded-Encrypted: i=1; AL+hErEAKASvMyXlHHYZJ1VlV7A82cdXsAIVP5A02xH6NXfllktH8fCbBhtN1F5HN0WOkqGkpLBG+g==@lists.infradead.org
X-Gm-Message-State: APuU4Z9rzdW2+A4+7KQiViSyYURjz8SmXRyDDB7CWVU5jbui2x282nJB
	JzHL2nmwqx+yjoJglwL5ZtsvmaXoKfJpsD2CDQSZiQVXetZLVmCJdF72kz1n2QZssRkZd8jizV6
	HC3y8dpoN9r08bq1dGyoVF8wL+w==
X-Received: from pfbld1.prod.google.com ([2002:a05:6a00:4f81:b0:88f:f68e:660b])
 (user=suseendranb job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:a4a:b0:3fa:c74c:756c with SMTP id adf61e73a8af0-4014e45e611mr30249926637.35.1796170827061;
 Tue, 01 Dec 2026 16:20:27 -0800 (PST)
Date: Wed,  2 Dec 2026 00:19:45 +0000
In-Reply-To: <20261202001946.1226273-1-suseendranb@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202001946.1226273-1-suseendranb@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202001946.1226273-11-suseendranb@google.com>
Subject: [RFC PATCH 10/11] x86/kaslr: avoid placing kernel in carvable high
 memory when extmem= is set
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
X-CRM114-CacheID: sfid-20261201_162733_124832_2779D656 
X-CRM114-Status: GOOD (  16.19  )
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
	USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Cold-boot extmem= switches early memblock allocations bottom-up, placing
direct-map page tables right above the uncompressed kernel image.
Physical KASLR scans all RAM without checking extmem=, so placing the
kernel above 4 GiB lands the image and page tables inside carvable high
RAM -- breaking 1 GiB contiguity, preventing a clean max carve on
secondary nodes, or causing fixed-size carving to fail with -ENOMEM.

Prefer physical KASLR slots below SZ_4G on cold boot when CONFIG_EXTMEM
is enabled and extmem= is set, falling back to mem_limit if no slot
exists below 4 GiB. KHO bootmem placement and virtual KASLR are
unchanged.

Signed-off-by: Suseendran Bhaskaran <suseendranb@google.com>
---
 arch/x86/boot/compressed/kaslr.c | 30 ++++++++++++++++++++++++++----
 1 file changed, 26 insertions(+), 4 deletions(-)

diff --git a/arch/x86/boot/compressed/kaslr.c b/arch/x86/boot/compressed/kaslr.c
index 290153818d0f..73c672d6f2ae 100644
--- a/arch/x86/boot/compressed/kaslr.c
+++ b/arch/x86/boot/compressed/kaslr.c
@@ -33,6 +33,7 @@
 #undef _SETUP
 
 #include <asm/kexec_handover.h>
+#include <linux/sizes.h>
 
 extern unsigned long get_cmd_line_ptr(void);
 
@@ -74,6 +75,7 @@ static unsigned long get_boot_seed(void)
 #define MAX_MEMMAP_REGIONS	4
 
 static bool memmap_too_large;
+static bool extmem_cmdline;
 
 
 /*
@@ -271,6 +273,9 @@ static void handle_mem_options(void)
 
 			if (mem_size < mem_limit)
 				mem_limit = mem_size;
+		} else if (IS_ENABLED(CONFIG_EXTMEM) &&
+			   !strcmp(param, "extmem") && val && *val) {
+			extmem_cmdline = true;
 		}
 	}
 
@@ -823,11 +828,28 @@ static unsigned long find_random_phys_addr(unsigned long minimum,
 
 	/*
 	 * During kexec handover only process KHO bootmem areas that are known
-	 * not to contain any data that must be preserved.
+	 * not to contain any data that must be preserved. On cold boot with
+	 * extmem=, prefer slots below 4 GiB so neither the kernel image nor
+	 * bottom-up direct-map page tables land in carvable high RAM, falling
+	 * back to mem_limit if no usable slot exists below 4 GiB.
 	 */
-	if (!process_kho_entries(minimum, image_size) &&
-	    !process_efi_entries(minimum, image_size))
-		process_e820_entries(minimum, image_size);
+	if (!process_kho_entries(minimum, image_size)) {
+		unsigned long orig_gb_huge_pages = max_gb_huge_pages;
+		u64 orig_mem_limit = mem_limit;
+
+		if (extmem_cmdline && (u64)minimum + image_size <= SZ_4G)
+			mem_limit = min_t(u64, mem_limit, SZ_4G);
+
+		if (!process_efi_entries(minimum, image_size))
+			process_e820_entries(minimum, image_size);
+
+		if (!slot_max && mem_limit != orig_mem_limit) {
+			mem_limit = orig_mem_limit;
+			max_gb_huge_pages = orig_gb_huge_pages;
+			if (!process_efi_entries(minimum, image_size))
+				process_e820_entries(minimum, image_size);
+		}
+	}
 
 	phys_addr = slots_fetch_random();
 

