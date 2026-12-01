Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76F4D606A68E
	for <kexec@archiver.kernel.org>; Tue,  1 Dec 2026 17:22:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pOdrkAv6;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=M4Ke2Tem
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:Mime-Version:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=4A4WBnV/oVOQ1cyapXTp7DmUqhMQW65PICBwYtc5VBs=; b=pOdrkAv6BcIOEcCQIC0eZPATfU
	a+qTT/CMCw/PXC1H632SeC+dnKe27BPKqKdLDP0B1b+uzPOf0b0TcrCtjw1ZyraiN0iqCgfT/eo9L
	/2mmxuTRIu6Cj0/RgondYMJ7OSj5GWJVVKEA/gpexs/Lx1uSZ24krkSo0LG7HWSRdumLHbez+EtPt
	JUBFvbUw+5uDGk/TM7zDfOHAqx0SMwZs+L8oZFIrbYVaUMU73FlUJpCFecw8ub3cHx3w2P4i6k2z6
	Av8KOmEzbf5EiA+ur98i3n55s7mUqu6Ys7E4oae7N/ezD/gB2hXmPvhLMCEYSZmTlKzzGbpL3rNjs
	OtSjCppw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYRYh-00000008uJ2-1Qqo;
	Tue, 01 Dec 2026 17:22:27 +0000
Received: from mail-pg1-x546.google.com ([2607:f8b0:4864:20::546])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYRYe-00000008uIW-17l8
	for kexec@lists.infradead.org;
	Tue, 01 Dec 2026 17:22:25 +0000
Received: by mail-pg1-x546.google.com with SMTP id 41be03b00d2f7-cddc4bde4adso6946546a12.2
        for <kexec@lists.infradead.org>; Tue, 01 Dec 2026 09:22:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796145743; x=1796750543; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4A4WBnV/oVOQ1cyapXTp7DmUqhMQW65PICBwYtc5VBs=;
        b=M4Ke2Tem7Oa1F8bRKnSiEeaaZrhvEn1a8SghDr0vvZemRoG4S2xik5qpMs3e02h48a
         E0Z7Y0CdQEPdBMMvxStFPA89Is2jUQfdX+GrZOoJyN8vZJxyYblm/VSBFZu+hKCFFZoz
         oIlxsYCjE3FHFQzK5A7MfkRgTuyqWFlg1ceb1Ua17m5QVsKjae0ks4Igr38a3RqTSqDg
         EAeG9dm58RdWcPAjTy2qHngNTKNV96ra64uY/UkXW+x6V4KbxP1LcAu6pmKNXdu4H/Ox
         WDL8Pgx2tIAgGRFn3MnGQ3ya78xisrCmdJVVIAXPwnoYZi8ZCU0vPikjjTsnlXdiU8qr
         06PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796145743; x=1796750543;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4A4WBnV/oVOQ1cyapXTp7DmUqhMQW65PICBwYtc5VBs=;
        b=O1ws07TIiSu9auWGDPDj+4yN6Z0FfTzeXgGG6iMzenCTT2/gSt9eDmkfCKHvuune3j
         Tx+/g7viOSedfzPlhhPN25brjSxJe//ncsS1GAtodu+tVwasblQDd+uVIkN8DlJWQjP5
         v7hVb34nW36IERBc9D4HaQOTC1hbbO9wHtxGijdUqb185nkVFliecXPHNRrD27eg2p82
         F4S8Vn3LisVf8Och8L6n2pO2sxUMPI38nXxshYowm9eMBwje2YPN+5IgpMvVW90hwaNt
         dIIYLuLdrWD7rv2m0VHHbShT/wk1uq/gGa3rcfy3To3pHxiffx+qGdCFvoKwG8xgFNBk
         f+mw==
X-Forwarded-Encrypted: i=1; AL+hErGLgpMj4k6D2wN0LzU/o+TI3wWj+c6bNwHukjj9i0QuEHdUMOjnj04pQIR2dROOL3KQR/CXPQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z8lQu7iXGroQalKJe60pzqKoguNspB+ejjX0FvH5HeUwJnSwVr/
	sldRQx//shzvLGXr247jC8VtsEoNfCf/G2J187h/glEuSZZip7BCKxadi1xVnQ+aoLbYe7jLdUr
	TPjTq0NX3vps4NwJaHPrSLYYLtQ==
X-Received: from pfev3-n2.prod.google.com ([2002:a05:6a00:c203:20b0:8b5:c1f1:e4a2])
 (user=suseendranb job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6300:6bd2:20b0:40d:f5c0:8533 with SMTP id adf61e73a8af0-40df5c08656mr7643561637.68.1796145742469;
 Tue, 01 Dec 2026 09:22:22 -0800 (PST)
Date: Tue,  1 Dec 2026 17:21:59 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261201172159.2671514-1-suseendranb@google.com>
Subject: [PATCH] x86/crash: Include Elf64_Ehdr and RAM ranges in elfcorehdr size
From: Suseendran Bhaskaran <suseendranb@google.com>
To: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org
Cc: "H . Peter Anvin" <hpa@zytor.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>, 
	Eric DeVolder <eric.devolder@oracle.com>, Sourabh Jain <sourabhjain@linux.ibm.com>, 
	Jinjie Ruan <ruanjinjie@huawei.com>, Ionut Nechita <ionut.nechita@windriver.com>, 
	Greg Thelen <gthelen@google.com>, kexec@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Suseendran Bhaskaran <suseendranb@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_092224_313496_0491314F 
X-CRM114-Status: GOOD (  10.12  )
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

arch_crash_get_elfcorehdr_size() computes the size exported via
/sys/kernel/kexec/crash_elfcorehdr_size for kexec_load() with crash
hotplug support. Unlike crash_load_segments(), it omits both
sizeof(Elf64_Ehdr) and the existing System RAM ranges when
CONFIG_MEMORY_HOTPLUG is disabled.

With --hotplug, kexec-tools overrides the elfcorehdr segment memsz with
this sysfs value and truncates bufsz if bufsz > memsz, so the loaded
elfcorehdr can be silently truncated on CONFIG_MEMORY_HOTPLUG=n systems,
and subsequent hotplug updates fail. For example, on a default
CONFIG_NR_CPUS=64 kernel with CONFIG_MEMORY_HOTPLUG=n, 64 possible CPUs,
and 10 System RAM ranges, crash_elfcorehdr_size reports 3696 bytes
(memsz 4096) and CPU offline fails with:

  crash hp: update elfcorehdr elfsz 8192 > memsz 4096

Add arch_get_system_nr_ranges() when !IS_ENABLED(CONFIG_MEMORY_HOTPLUG)
and include sizeof(Elf64_Ehdr) so arch_crash_get_elfcorehdr_size()
matches crash_load_segments(). Tested with kexec-tools 2.0.32 in QEMU
under the configuration above: crash_elfcorehdr_size reports 4488 bytes
(memsz 8192) and CPU offline updates elfcorehdr cleanly.

Gemini assisted with code analysis and the QEMU reproducer. All changes
and test results were reviewed by the author.

Fixes: a72bbec70da2 ("crash: hotplug support for kexec_load()")
Signed-off-by: Suseendran Bhaskaran <suseendranb@google.com>
---
 arch/x86/kernel/crash.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/x86/kernel/crash.c b/arch/x86/kernel/crash.c
index e6f23933a6df2..49bc4bc5ebc0b 100644
--- a/arch/x86/kernel/crash.c
+++ b/arch/x86/kernel/crash.c
@@ -433,7 +433,10 @@ unsigned int arch_crash_get_elfcorehdr_size(void)
 	sz = 2 + CONFIG_NR_CPUS;
 	if (IS_ENABLED(CONFIG_MEMORY_HOTPLUG))
 		sz += CONFIG_CRASH_MAX_MEMORY_RANGES;
+	else
+		sz += arch_get_system_nr_ranges();
 	sz *= sizeof(Elf64_Phdr);
+	sz += sizeof(Elf64_Ehdr);
 	return sz;
 }
 

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1.911.g883d8bcb20-goog


