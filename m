Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14C65606A32F
	for <kexec@archiver.kernel.org>; Sat, 19 Dec 2026 10:29:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=USiqbhQ/;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GFLDz/wO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mD1jpAe1jd5B1U6cTXfnTJMP9gRLTuKT/Jr+VfppIgk=; b=USiqbhQ/g6camd
	lp3Mmm+wqQc4Or2H5vneKyzQGroFWAPKoDjawzecZNu0z6wg5crjL2Rr/6bTUvxMV3FNjR4tbLBLG
	NKDVs9Y2CG2sWHxoO4pcThjQmTuiCG/TOBLYzlGRKBePRMXQRlIcx23emyezPxShTMnR5Bceordjn
	zLiB3Wd3I4JotMQ6bAbYmxB76UUYQjnTBaTiSfi1r/7pdLahSFoOxjN+dahd3IKb6LxTb3bKsXR3k
	shzxhxgStxVB7oUPhjJajNXTlM13f5KL9W0edqUXeEQsKeFwkgJ0JFLo7HY54+wrE76vbu6MH1CxM
	15CsIikExgG/fFHvIRFQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xerh3-00000004aia-3EH9;
	Sat, 19 Dec 2026 10:29:37 +0000
Received: from mail-pg1-x52b.google.com ([2607:f8b0:4864:20::52b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xerh0-00000004ahf-2SZX
	for kexec@lists.infradead.org;
	Sat, 19 Dec 2026 10:29:36 +0000
Received: by mail-pg1-x52b.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so1192301a12.0
        for <kexec@lists.infradead.org>; Sat, 19 Dec 2026 02:29:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797676173; cv=none;
        d=google.com; s=arc-20260327;
        b=p42tQ1+Ao23rbGBYtnKuWVnN4k4LNEPA2ATz0le36WixOj8CJOtsg3VjWAKK8Sg23n
         aASWXLHt0YXLu4Dkaj3Med2h8Cm18SrQ5kQOW7IwMy37tSQIRTKQRNKvKoMj67bTz7YG
         8ulArWY1RSHWoSQqS+sV/0mqxqT4/hrYzn6GySWNq3RtpNtTLG/EKUEIQjZ8ReynVr9e
         EtLkvrtZka5MTZBamo1gxqkJGOKmwarLKUyKT8HZVmxwycqUmXre3U1XbOPqDiUmHsSb
         YERXSCo7cnSwNE8XOy5l1HN0TcUdK8QIBEdl3jSkeO9NrqD48roKL3TxkAA3ARg3pJqB
         PZvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mD1jpAe1jd5B1U6cTXfnTJMP9gRLTuKT/Jr+VfppIgk=;
        fh=y6jmXeXJJa0A7mp1YoAJvtzhhKO8AdQk9NtOmWlu+tQ=;
        b=UE+an+hEkdk9qrHRmE9z1XfLo9nRZip3YaXuN3nigel4X3uUZh8BCijgow6CrhHwYj
         c98yyM9t33DUCMB9z/OXP1X+UjRVaIw/HUNRglz3C9RbDrODy85sCc6Psaxv2txeKg5F
         X7ekw78v6loApxCoqK0IiCP5+ejs+xCMgA8eGLSGq0Cd8LI3FUro6qkO+qCGGJzOXR3c
         LDaBul2p0OZ2g9EDetyl77qQRjGUjksxMJzz5Ch5Q4sO5IhV7c/FCqL24sOw8sHuy2xe
         a0jQsw+OtebGva5fA5Mf/CSKW5h99hKcjJbU7Yf/+VSjXCTIYzu+dcsGsrH4QaNA7Svb
         VMsg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797676173; x=1798280973; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mD1jpAe1jd5B1U6cTXfnTJMP9gRLTuKT/Jr+VfppIgk=;
        b=GFLDz/wOpyrxAHBnDChsiqINQyWXoFk5kuZuBSoo2OhdAe0fxhRWMRAZ8bbd6gMReh
         rEl9q/SWq5bdRex9mDOr9SNmZOdUCt7GivIM/l0nOYXOoi/3/ZRnA4h+iaxGBtEnIV5l
         0FMjLNSSOtzVxdcljbRNHk5ZYm50UL+RuEh4Hz/flWIWWJ/gPkvQ/mdmaCu39c/m1Zjp
         wpR465jqI7fYDwuMiSnEcU7L9QqoANE80OY2/+988ezMzqlgEltoL3U9sOaRzZ2S9trs
         yx0GW4Tm6lsLNGrrkUrF9eGbaz3zTDxoSv4miLH4Sz4/7DFCFb2hj6k9242fQC5c9pe3
         uvgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797676173; x=1798280973;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mD1jpAe1jd5B1U6cTXfnTJMP9gRLTuKT/Jr+VfppIgk=;
        b=SR0u7betjJresyJDIvZxCfyliKXJObuGyjxyT8aAQNiWDGDzq7BhZpWe64vj1JX+YE
         LxE2bieP6oNuJAb32BVrtMIJKD+DWgu1ze8u4+TwhVcdtkQjm6XoNaaIDZf6OaU8h1i2
         XKMTIpmPaxdRSuDs30FRAvb5erarI7gifXJOvoji7uL/FBwJPWLwWqgfMUoNjtp2zwo0
         Wl9bhK+lgGIOvXrbDmol5AUl1PaYgSgiVlH1jtPn5DANznIXbxAnGtT0APLd86yH5Arw
         NaFq/qbc81W6iae0lrV41WbBgJew5D+o+jjYiJU6taH/w9fF2+GJJdJIxh3kVi35L6nC
         1WPw==
X-Forwarded-Encrypted: i=1; AL+hErFGQP9FwK565JzyozInbak70DWEk1PZ76NsxDHkHbyIwGErq7TdhrwHbPx1KnkVc85JwBMe/w==@lists.infradead.org
X-Gm-Message-State: AB4q+uFRb3WWxSJ0MY9Dtw/Tg6o3e2nR2TCCyS7VBJwwHm7J78znaHRN
	N+/7Ca5S+9Op5kIuxdbU8Lw1IcEWPRWe04W1HfLa5ZCGT0QZSbVBueb9NmNfXeC9ntfYZGeky87
	7u+yli8ZSETJBPA3XCXezEvPwFSgajiE=
X-Gm-Gg: AZFdTZdSm5gRTuQrG91SrwDuRlwA3uvHPm21qBtwXj+WdBBSLAUuZNId1kNB6RJE5Jw
	PxtvyxfqSCxpxgqVAPicSYeyvC2bCQqT+pcMwRqGhmZa0pZZM9XRvYNDZ34g58WL/mhYPYvX39q
	lhE4TD8SuTc/yFzEvw6aK7MedBUMI69ntSXJye2UNCca72MlXIMZHIpDngU8Tt69ee/MNP5FL9T
	KeNq1HQl2B7ki5i0e14hhPSJc6XT5BNRGyUErrASVMYibwpbwXY21ITQrx7ms45aUxgOjx+7Fx0
	bUQ5r/ADyTCEbX43LrASyGJOUHbAuauGV95RyF2pbrf8bCJ6wd7RdNJuk6yGBOBAOeywcayH9P9
	HAD1h78wpLXR32k4HA9PQexjqHRMmI9SmBAp7+gRmxjGMFmJKrotZdU1fcqIkPZB9iJuMf2PI/I
	PyhuKGbi3G52hCq1aEX9sNY4e/QXkqa6Iev5WcllHYQxDV61ZfR+V1kNK81kVL8vator2+EWI8K
	w==
X-Received: by 2002:a05:6a21:e097:b0:3e2:9187:4679 with SMTP id
 adf61e73a8af0-42cb748d869mr1282296637.53.1797676173263; Sat, 19 Dec 2026
 02:29:33 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261216102159.1434-1-kazuruuni@gmail.com> <CAL_Jsq+3MBrU14r+Zr1XvvqHc_0nSR-+sAPWCQ0q-7xree9L2w@mail.gmail.com>
In-Reply-To: <CAL_Jsq+3MBrU14r+Zr1XvvqHc_0nSR-+sAPWCQ0q-7xree9L2w@mail.gmail.com>
From: Seke Kazuru <kazuruuni@gmail.com>
Date: Sat, 19 Dec 2026 12:28:57 +0200
X-Gm-Features: Aa3M54pAY61HigwpMaPzlyTs49CNynu-t6nJfulZxa4Oq83logubArKo4gkt3KA
Message-ID: <CAJATrkyeXgE3Ghqv381xzv-Sj846pB9eet=b7YF_m0eyB0Pf9A@mail.gmail.com>
Subject: Re: [PATCH] kho: restore the linux,kho-scratch device tree property name
To: Rob Herring <robh@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pratyush Yadav <pratyush@kernel.org>, Saravana Kannan <saravanak@kernel.org>, 
	Alexander Graf <graf@amazon.com>, Chen Pei <cp0613@linux.alibaba.com>, kexec@lists.infradead.org, 
	linux-mm@kvack.org, devicetree@vger.kernel.org, 
	linux-riscv@lists.infradead.org, regressions@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_022934_810941_9E54A71A 
X-CRM114-Status: GOOD (  25.61  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Rob,

Thanks for the reply.

No. I do not know of production users, and I missed that part of the
review. Could you point me to it?

What I would still raise is that the failure is silent. The new kernel
finds linux,kho-fdt, does not find the range, and returns from
early_init_dt_check_kho() with no message, so the preserved state is
gone and nothing in the log says why. When the KHO compatible strings
differ, KHO does say so ("handover FDT ... is incompatible") and
disables revival.

If compatibility is not wanted, would a v2 that keeps the new name and
only adds a pr_warn() for linux,kho-fdt without linux,kho-bootmem be
acceptable?

Thanks,
Seke

On Thu, Dec 17, 2026 at 5:02=E2=80=AFPM Rob Herring <robh@kernel.org> wrote=
:
>
> On Wed, Dec 16, 2026 at 4:22=E2=80=AFAM Seke Kazuru <kazuruuni@gmail.com>=
 wrote:
> >
> > Commit 8ebd2eb87f50 ("kho: rename KHO scratch to KHO bootmem") also
> > renamed the /chosen property that carries the KHO boot memory range,
> > from "linux,kho-scratch" to "linux,kho-bootmem". The writer
> > (drivers/of/kexec.c) and the reader (drivers/of/fdt.c) were changed
> > together, so a kernel only finds the range when the previous kernel
> > uses the same name.
> >
> > The property is part of the handover between two different kernels.
> > A v7.3 kernel writes "linux,kho-scratch". v7.4-rc7 looks only for
> > "linux,kho-bootmem", does not find it, and early_init_dt_check_kho()
> > returns without calling kho_populate(). The new kernel then boots as
> > if from a cold boot, and the preserved state is lost without a
> > message. A kexec from v7.4-rc7 back to v7.3 fails in the same way.
> > The KHO and LUO compatible strings are equal in both kernels, so
> > nothing refuses the pair. x86 is not affected, since it passes the
> > range in setup_data.
> >
> > The /chosen binding in dt-schema documents "linux,kho-scratch", and
> > no released kernel writes "linux,kho-bootmem". Restore the old name in
> > both places, with a comment so that the name is not changed again. The
> > rest of the rename stays.
> >
> > Tested on QEMU arm64 (virt) with the liveupdate selftest
> > luo_kexec_simple: with this patch the preserved session is retrieved
> > after a kexec from v7.3.8 into v7.4-rc7 and back; without it, neither
> > direction retrieves it.
> >
> > The fault was found with a cross-version live update test harness
> > written for an ongoing study. The harness, this patch and its
> > changelog were prepared with an AI coding assistant (Claude Code,
> > Anthropic) and reviewed by the submitter.
>
> The incompatibility was discussed during review of the rename and it
> was a conscious decision that compatibility was not needed. Are you
> saying that was wrong and there's real users in production?
>
> Rob

