Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEC62606A6A7
	for <kexec@archiver.kernel.org>; Tue,  8 Dec 2026 21:38:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q4oz1woX;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=LFvTz9JD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:Cc
	:To:Subject:From:References:In-Reply-To:Message-ID:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fPbyV6TXfgCDirZxiaQZOuWuBhgPp5qH4xZSpCCUmxc=; b=Q4oz1woXNNMkDqPb038ueQnONa
	srm/uf9KDT2FBFNY75FxZo/F6l2ZYBiJ1XmkjmdiYZMIQxrXOtEZmOuCbpcUA5XuIwPXhuYtFUhYK
	OJvcFo+dXU9ZFUwF+5pXPTyjSEDs3G7vavYo8dLtGE6vblHn9MQCabQl+ePT2WKXQfWtL6Br8OcGv
	Re+2tI7nYB5uzVOWhbQm6sEwf5LoDKqUxEpoYxIjKACr6qvpMrr0U6eB8Xid7tBuG+A/ArrHvOig9
	arafeRdbKSt40c0hF2tTw/xKV9tEyt9BwnYL2bzt72YC1GMTPvZrGgmhjqZo/vL1hamkc30fSNCCX
	oTyjqqVw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2tK-0000000ARKC-2FZd;
	Tue, 08 Dec 2026 21:38:30 +0000
Received: from mail-yw1-x112f.google.com ([2607:f8b0:4864:20::112f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2t6-0000000AR5V-3WPh
	for kexec@lists.infradead.org;
	Tue, 08 Dec 2026 21:38:19 +0000
Received: by mail-yw1-x112f.google.com with SMTP id 00721157ae682-8b5e346b658so3652987b3.3
        for <kexec@lists.infradead.org>; Tue, 08 Dec 2026 13:38:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796765895; x=1797370695; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fPbyV6TXfgCDirZxiaQZOuWuBhgPp5qH4xZSpCCUmxc=;
        b=LFvTz9JDVfdJBb1QWdq5aPgaBqftrUvuDa01jwEpusKyOI6p83TKdGxRQS0rBKlEnv
         M86NHQ8PDVgwQupiacXaDcN+7pmuKD/Mnlp6A5lJPDrgyX52Y9VTXXN9flu1ySRAJno1
         kPCXXlSE+5kn9Rrfc6aTWRFiK34seirYALsho=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765895; x=1797370695;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fPbyV6TXfgCDirZxiaQZOuWuBhgPp5qH4xZSpCCUmxc=;
        b=ZV8mCd/2CAxPZ7lBhKItOxQ4t+nT/jEGht7OY/Q+HftqU8u+5kgN5N+0HZmgRceUkU
         mpIeK2+ZbaNCdxxFuz+rHcDSLA9nELRXUAcbSPgJE08XqNsh3QkButR0DLDd1tmETm+W
         e/xtJhr4kE5Z3XExAg2kfKRBuwJt4N55IG3w+mSM3rH1UHSsMz18kD3mGQ6/15iHAFHZ
         ZBPo1AaSC35gKSSYjSxCR03EG4ehnwzyUbetIzvA+QsFn0SzlcUU6Sd3WyVVO1HBgSjg
         xCgCNNGPszJzfLCl79d5dkXGrTT130DLJftAweVXSnKIpiUIhY5pgV759uu2IHZlZV2d
         ohDw==
X-Forwarded-Encrypted: i=1; AL+hErGCMmRLLAAHC3LSry2kRBVZZxZ7OE+DXEOZoDajf8wqrgs0R7cSUFV8Gi6WwNETZnzXK4IvRQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uECgW8+8deefWr6ow/799SKtfUv+yg0/g8h5wk0/oQX8bdekoZr
	H4LqkdpSt4X4sMOW8eS0s8K9FO1IqCR70PZAwNoqZsXlLmru1zNGtwo19j/Zr+RbmhE=
X-Gm-Gg: AZFdTZeS+dUEWHiKMbRE6C8TYS0K/tSGEmYmugJFOghmm7adjyWvZRZ7A/aQFEcwCwA
	6uwtm4JdYXJRll27FdaSU/9fkhuKKuKg5dnklDsrxBPneKus7HhwKZii0CrDm4lvVBzRj0i1+DW
	ftbMp9iNb2QPHNx/ossiCZTHcw/CeionRlKwryAuko/hscZlAu4Bt86Yfu3KVNbBQaaI0Qn7TWV
	c5IZhoY15fRtXBGdb2zWdIY++o8X5v4pnz72F6TfWVKC5IhykmrCHKe9lNQcZE4gNZN2GowG721
	ZDA3uvVFXcXhvNSdnn8dv/1l4L1eFCm+TSNHdqhv3Z9FDPMkOkvAZ6aqtEgFqP5QIi26qK7a81P
	1C9Cx7zHl6kY4WYL7TE058iDm07f5fgotvvz/F4aBsUDrTVVah0PSXv24AIuWMGjIW/bJS99PZl
	hrKqgjK5vdUeleNgvzMetWDcCp74Pnvwx5yIdVfqm4E/eh1yhvC6Fp36ZlyDA9uPM3/bLcfVHCZ
	9euqGo5UHI9iqT+emm05jLpghNl6t92FHZ9R0Mr2rpSPi4SfKHMrOtYSP8NXOG+eL2MrVkgmHmQ
	G4/5pZbS8Pep3kR/K+5lRdsK6S9AKgjoltQcaKUQnw6Qxye3+F86OTx6zW8qzGvvvZghU9S+6no
	xD7kwOLpjt7XE4tuc5zjPA8wgjlu8tH3X42LdteyKN92iOoGy0USpZxgwANDE/4QD+dC7Z8QC2P
	MhlhbR0GzwsIXZ6sGCASdl1qCC0W4K7bsyZf4sq+onvDsEM2ONOcBOFMepwDd+H41oaC8KVzAfU
	O+MwLSIZErdGqXX2nc=
X-Received: by 2002:a05:690e:4001:b0:67d:b729:eee6 with SMTP id 956f58d0204a3-6802db60b79mr206894d50.85.1796765895387;
        Tue, 08 Dec 2026 13:38:15 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cb13c99sm390566d50.20.2026.12.08.13.38.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:38:14 -0800 (PST)
Date: Tue, 08 Dec 2026 16:38:13 -0500
Message-ID: <4c84a50d9a7baf833e19bce790fdcb759d5f5bc3.1796764253.git.chris@chrisdown.name>
In-Reply-To: <cover.1796764253.git.chris@chrisdown.name>
References: <cover.1796764253.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 2/3] crash: Don't report a misaligned crashkernel offset as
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
X-CRM114-CacheID: sfid-20261208_133817_184654_D9113581 
X-CRM114-Status: GOOD (  13.81  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

But the memory isn't in use, the offset just isn't aligned.

To fix this, let's check the offset's alignment before trying to
reserve anything, and tell the user what it must be aligned to. With
this applied, crashkernel=256M@1000500K on x86 gives:

    crashkernel reservation failed - offset 0x3d10d000 is not aligned to 0x100000.

Acked-by: Baoquan He <baoquan.he@linux.dev>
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


