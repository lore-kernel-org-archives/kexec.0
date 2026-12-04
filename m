Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E66E606A32C
	for <kexec@archiver.kernel.org>; Fri,  4 Dec 2026 20:59:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=e7C60RZb;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Y7ruDEcu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:Cc
	:To:Subject:From:References:In-Reply-To:Message-ID:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UELp4OLKJodXFwfGN3TSJdqrrp+fG0bikEhA0CgztaA=; b=e7C60RZbzuPNQ1mhVDMq4zfGAY
	/Bnbqf6TfFMYP8QPVIsa9e17wQd2owxystu0cbrUfwU5NUbSn/iz4SSmRaCXaT10yPHGhMHpmoNMS
	yNsGfVhneXrVP8X7kPwZsjOEKHNjhU5HalIZ+Y3fE93+9lzz6yqjgitRmwxGiUtmCgzOnO3MN8XWZ
	nU9x+67eETLXWdPFp2M2XfjYUjZItulavfwjeOOTj1pxIp7Hj4pKlKYXSuKafKR/CfARQ5pMO9ylj
	ZNFwItlcbF5XMsYKgyPyP6q60GRwFd2f/Y5xGsYG9pQXu0yiTuHjOCKWne/zW/GMXXZB1S+FVewOp
	vfA9tBzA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZaNI-00000001UjN-0Jjr;
	Fri, 04 Dec 2026 20:59:24 +0000
Received: from mail-yx1-xb12d.google.com ([2607:f8b0:4864:20::b12d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZaN3-00000001UhR-3EGd
	for kexec@lists.infradead.org;
	Fri, 04 Dec 2026 20:59:11 +0000
Received: by mail-yx1-xb12d.google.com with SMTP id 956f58d0204a3-679a2b5fe87so1044560d50.3
        for <kexec@lists.infradead.org>; Fri, 04 Dec 2026 12:59:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796417948; x=1797022748; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UELp4OLKJodXFwfGN3TSJdqrrp+fG0bikEhA0CgztaA=;
        b=Y7ruDEcui9KMiy5F+uDOli+fqxbWcZmTK2KGCoq6DBkfn24B7DGoQLG/c6OCuchrHn
         UkepunKhyiauGGJyYaH8bHa5JVy71TBBHgd4a/vOECspfhz2v70ObMSj8xpEE6AENM7D
         eq+QC3P2hjz1O3TyUPrEQLZjXSRTIzvInD5J4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796417948; x=1797022748;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UELp4OLKJodXFwfGN3TSJdqrrp+fG0bikEhA0CgztaA=;
        b=N6HI6/FV/vOvac3hinvqfjVgLwqvEim2nsJeVKmMIB3nmdHkr4KjxHOzaACkbw0OY2
         xM9Dcwugznso1glAAfbR8qr1ObwwRi4tRa5GuCJAktVI9jRDCtU2ZIIQApM/t4K+4GT7
         iEf97BD6fkDIUgaZ0qa51aaZjBBJTw1HvRzXe1HPF45xtv/ma+PgkElMt9TcSgsaws4c
         B7ysYRyh3J8Ar5yU0VWKBgI3yTrhwm1EXDpk/XfSXadtW88Peav6+Z1QCge3zydKLOg1
         sfiWdRmhPpwCYQiF/KnLn9iX9pidkft/Tu6GB3hy66xP3gUpIJo5eDxEIEpxB4+cUGTK
         y1CQ==
X-Forwarded-Encrypted: i=1; AL+hErFHtdjG8gwY4bKXlua8UCPbLug8ifYVqhQmnR4BAg9kpw6vFDSLX3F9UW8UXCHrpBVX++nWzA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEWyURLyKdVIaBLWvMv0I/MFXiI8jnGLK4ckkAT55C3w5yQVvU6
	N2/YgGXV7uJBM4bnd83E4QCOUpH1WYZMy7bk6diAKc7Ng6nSeN89JLXy1efo/ZTbrN0=
X-Gm-Gg: AZFdTZdv5hbmjKR/a6VuKYpJwxyj/ZfIPiJOMOao2fwCjUsd84sv0wDqdIsgME/N14i
	O9X3altxHhK1TgHnLtunvjqFLth5M3KqYKWmMb0xix7m86538ERJnS7Qi3/OCB1ZztbGgoTD4Zp
	wvlRKj2kuIgjjhTU2u0ZlsoGu9p5BWCxfxchHhLvpiXuEWVLDKP+JHr9jGhqeulMLIZbcWa2KlZ
	cr9N6FGVsPfoALgzZ1y9CyfScD4HWydFrDWiAXZgVOuJM+49VpGtJ9Sdx4k8I1jdmUC1kF9z2o3
	nu7RgLrKHt6q3Fjm2i5KfOCtfq+u3PzoA+0G5gRNLY7CyU7G33ejTM3lo1B0R1V3eZenybIVZWv
	pNpx5ZKEPtye1cUtUfTkdcUD2/jbP29BuQqjsXy+FPYUfM8K/FVTfJ+Ahr8iEKCJKml3W2MCOPZ
	yIJxSJcXL5YZPJaTuY4k0BasaqVSFK0JbZc6mu/X74t47D98LK7EnDMqBE6uW5EL4WRSdQ5Q1+k
	ZMIaTEt8bEWHKEFN6Bwu8Nv61V/KbNrBwEQ7ewLJkaDQCoJJEvIr1FOhGAZqBUo9syy2qYc4pDA
	CHfoHKwKggJjN3ZeZ7dtns7F4W0KC0QueaIUpO/zieXo6V2NPySmKg2fpHltoGPgWmq6NoEKzDc
	YAb2nkKc4s93uEYFTY3k416mHOonljWUiP9sH1Y5UBMmRcTbFEpp/0O2HzFZrYeMOBYnFqxyfOq
	a1tWuEcjGByAGkQoQH8O5wF8i5G8aEw2BWhIiLOd4YHEs2DcxzX91/YzBu9flLMZ2B19kpk9TAd
	s4GSUG2D8sneANJEBhHbJA=
X-Received: by 2002:a05:690e:11cb:b0:67c:1218:f0d9 with SMTP id 956f58d0204a3-67f72437852mr1299226d50.35.1796417948400;
        Fri, 04 Dec 2026 12:59:08 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d9a917sm14950757b3.29.2026.12.04.12.59.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 12:59:07 -0800 (PST)
Date: Fri, 04 Dec 2026 12:59:06 -0800
Message-ID: <6416d6f5dfad381bcef751482a4cbecece14ee3e.1796416344.git.chris@chrisdown.name>
In-Reply-To: <cover.1796416344.git.chris@chrisdown.name>
References: <cover.1796416344.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 2/3] crash: Don't report a misaligned crashkernel offset as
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
    kernel-team@meta.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_125909_818871_EC6A0185 
X-CRM114-Status: GOOD (  14.33  )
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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


