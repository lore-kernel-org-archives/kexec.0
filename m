Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 176D2606A31C
	for <kexec@archiver.kernel.org>; Mon,  7 Dec 2026 20:35:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1WEj5+Jh;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=hcJsW1is
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:Cc
	:To:Subject:From:References:In-Reply-To:Message-ID:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UELp4OLKJodXFwfGN3TSJdqrrp+fG0bikEhA0CgztaA=; b=1WEj5+JhzxYcBSqp/v1k0VCZIz
	kPdAh9exAfdbeA4ofm3R7aS3ped3yzrZq9BjNv84OyqADNOY+I0BWiEnICifvFBHUWhxpfnD5cWC3
	yfHoHLxjAjm9Z4nOLzbZxIMnhfpGQSCnhOaRjsomapDv21mrYgdG6blsDxjGPKayj0CsZ4exAR5hY
	1WEnCIizVM9lwD7lIPzFk60PDVM5w7aSMep6m3E+mOjZvwzxJZnzjnlYdmdgswR4YFFiQPWqQedhj
	1esBsYmLILDruaRjIYMEllAdRpYC1ZOUOieKvrSn3tnCTNqYHr5qZ5wL04SpsnbxHxVlBkIEtKn67
	/DgFfxvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafQn-00000007FDD-3LKP;
	Mon, 07 Dec 2026 20:35:29 +0000
Received: from mail-yx1-xb134.google.com ([2607:f8b0:4864:20::b134])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafQb-00000007F7e-3jIA
	for kexec@lists.infradead.org;
	Mon, 07 Dec 2026 20:35:20 +0000
Received: by mail-yx1-xb134.google.com with SMTP id 956f58d0204a3-6798eb0d190so2832509d50.3
        for <kexec@lists.infradead.org>; Mon, 07 Dec 2026 12:35:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796675716; x=1797280516; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UELp4OLKJodXFwfGN3TSJdqrrp+fG0bikEhA0CgztaA=;
        b=hcJsW1isKUr5H3LlTK6LN2JhjvTm+jRrq9iTo101zJEcwyTQwjkoXtuYrojzLPyVaU
         nI8oXNLsncFWKn0iKtkp52+StQDxqTvNmAPwrAmKCcuW/vP0tbfaI7NGBKhh8X4hwzH7
         +ltuiynmInhJOBP5etsELnS1sXDYhiOPFJWHg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796675716; x=1797280516;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UELp4OLKJodXFwfGN3TSJdqrrp+fG0bikEhA0CgztaA=;
        b=l4PoNpZ7IUinSLwlbxANyTH5tykLhzvk/x4egOB6RsNoRjpI6WCPqDeFimVkydZcjb
         3BoNCqAMSdVy/Wa8UE4hW4dHkADiH4tb27G+Wu9DY1tc0+EWInGtAmErbG8SHfKD7mRr
         iJm5isEDYAy32CQM6UohYcKBqbmchzF7nyGAIYBapDwfhaV8B0KgdjNKJOv8ZeAwlfU3
         YLzG1fOvbADCRxTv+NSwZkfKlqFjWQgaMMmfICTtMUsz22k+uPG/IXoqMpc62WrmM+I3
         QZmMBc17kkmhOz4tQr6C/uFudCY+Q2XjVuH+V7K65lHprXCGDvZABl047Oe/M/MoQMbd
         b36g==
X-Forwarded-Encrypted: i=1; AL+hErGmmjgMQkQLVBIYPBLJcmKZQcm7pGm2AGSmrooUtd6D+rYGWordSi4hDSz65iolx+PdW7eLUQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uEMnPnXLmkw3OmWwbcTt7pLIW6rq2hLUiWIzbTG40YE3cjaho4d
	Cx+b4W4nI1CfnJdG3R+eP+iEU1Jwcu+IYChmXliLd7WIUbd8iakXWzk+RBuJr/CdbgE=
X-Gm-Gg: AZFdTZcHeGxxLivnHWUapkVnw79rIlko7V8CTJmh9i0SdXV8k/2RgoNLas+G4LLkgW7
	SsAAZOKjosUiw+ZGnPGLHLrZIouHLC2gU6mARUsMuz6yJCY9OrJrm0mUxTYaISfPb/lYvnUMjx5
	xQKk8yTVHc9Bt6TcfvLKwnm3cNVEzZLyV1CiBL3rJWDUmjJH2pDfyl1MWzVzlAUACfwwfZosYcp
	i0CDq5YyWHIAFecWFSYUEp+oqGkC6ZO/1VEL1THWv8E+JhIF0RQdrYCVSE1/G2PCbid/ohBfyhi
	RhEZ1Fbj4ugaalnGGHy/dVurWTiQTlZMe7j7uhEpOUqIl9/YbZmfIINj+inceEEFKSMvKdfDZFP
	HgW7a779JSjLwHTEUzGJJY44BWqaMjUnH87yjrR+o1mEztXDtoDXHvb+m+7JhtY9UrZZDy8143R
	s89E8u9t/umQsrFSJvpLrYVL9CaMS+f0s426HWT2pzxUly5See1iBcEMwNOtxPf/zyt1DjPXhgb
	QYZzeCOqVEPqxme0F18OqPNBsKHh8jOQGy1XSou7vuzOz90SaGh5LraZFiAIC8I8lt3pkFHwynZ
	FCqbIirfxVcTuF/OR4UaFm12PAxLlloKPU3bch1CuKaJvbCnHn4pxA6UEhSvm2vPpgmf1jLRTiQ
	792D/O3gC9n9skkcu3TmaU89W8n16yVGZzx6wawFNFZ2d/baonLgqNPBf9fDxwr0a+aGsfTwgVf
	riB4I8wl76HuG/TnGRAjL2Rw/tZKprG/UbcIb6IiXR6aRgRRZjFqNxI0CBCkGQWak+jmEFdGIff
	ng5Fm/ufGo5/QFPsRHIFTo=
X-Received: by 2002:a05:690e:80b:10b0:677:d419:8a27 with SMTP id 956f58d0204a3-67f6eca051amr3502168d50.51.1796675716590;
        Mon, 07 Dec 2026 12:35:16 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd067absm5021755d50.12.2026.12.07.12.35.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:35:15 -0800 (PST)
Date: Mon, 07 Dec 2026 12:35:14 -0800
Message-ID: <aee3971352153a06f24f3c650a1d81d3c8ddec8d.1796675686.git.chris@chrisdown.name>
In-Reply-To: <cover.1796675686.git.chris@chrisdown.name>
References: <cover.1796675686.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 2/3] crash: Don't report a misaligned crashkernel offset as
 memory in use
To: Andrew Morton <akpm@linux-foundation.org>,
    Baoquan He <baoquan.he@linux.dev>,
    Mike Rapoport <rppt@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    Pasha Tatashin <pasha.tatashin@soleen.com>,
    Pratyush Yadav <pratyush@kernel.org>,
    Thomas Gleixner <tglx@kernel.org>,
    Ingo Molnar <mingo@redhat.com>,
    Borislav Petkov <bp@alien8.de>,
    Dave Hansen <dave.hansen@linux.intel.com>,
    x86@kernel.org,
    "H. Peter Anvin" <hpa@zytor.com>,
    linux-doc@vger.kernel.org,
    kexec@lists.infradead.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com,
    sashiko-bot@kernel.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_123518_157913_BFF17C77 
X-CRM114-Status: GOOD (  14.79  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the offset in crashkernel=size@offset isn't aligned the way the
architecture requires, reserve_crashkernel_generic() can't reserve
anything. Rather unhelpfully, it then prints the following:

    crashkernel reservation failed - memory is in use.

But that is codswallop, the problem is that it's not aligned, not that
the memory is in use.

To fix this, let's check the offset's alignment before trying to
reserve anything, and tell the user what it must be aligned to. With
this applied, crashkernel=256M@1000500K on x86 gives:

    crashkernel reservation failed - offset 0x3d10d000 is not aligned to 0x100000.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/crash_reserve.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/kernel/crash_reserve.c b/kernel/crash_reserve.c
index d3364242e3a9..817cfe6b7d93 100644
--- a/kernel/crash_reserve.c
+++ b/kernel/crash_reserve.c
@@ -400,6 +400,11 @@ void __init reserve_crashkernel_generic(unsigned long long crash_size,
 	if (crash_base) {
 		fixed_base = true;
 		align = CRASH_FIXED_BASE_ALIGN;
+		if (!IS_ALIGNED(crash_base, align)) {
+			pr_warn("crashkernel reservation failed - offset 0x%llx is not aligned to 0x%llx.\n",
+				crash_base, align);
+			return;
+		}
 		search_base = crash_base;
 		search_end = crash_base + crash_size;
 	} else if (high) {
-- 
2.56.1


