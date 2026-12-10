Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C40F9606A693
	for <kexec@archiver.kernel.org>; Thu, 10 Dec 2026 11:50:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=avrmiPzu;
	dkim=pass (2048-bit key) header.d=scylladb.com header.i=@scylladb.com header.a=rsa-sha256 header.s=google header.b=Q8by/aQo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=v+UL2VklzEdHIgLUQwOV/jOYsTM/QsS1rlBshp9qPqE=; b=avrmiPzuKv9a24
	t2SKdwEtXXs500l6zN9qmd+IYHJIbuzkc1oArCMcMT/t19/eLraFFrO8K2YohndTO2TUG+IVZ5/1A
	xoYRug/97NHEwb6IWk6iKOiNJiUkpvr2VVv2fJIEDLyfIcTjQmCUpZ+23xWk1xj1eFKufwdTkaxS5
	5d6Hb9W+w+5oFMfPBwrV8afp3AYjq0I7H88pqcAe5S/H4LprSsAH8UTYAy93ZW6gTE0Mr9GJxJbrw
	KVOqCGcMSrO4fN4Sn9tnm4JRy/mh8iBupahmlMK3Dwry/dTGH3yzNu54/F52dqwgnljimQuq8UvAK
	IgYzQnp92EJE813xk4QA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcf1-0000000EqFS-1fpD;
	Thu, 10 Dec 2026 11:50:07 +0000
Received: from mail-vs1-xe2d.google.com ([2607:f8b0:4864:20::e2d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcey-0000000EqEw-2neZ
	for kexec@lists.infradead.org;
	Thu, 10 Dec 2026 11:50:06 +0000
Received: by mail-vs1-xe2d.google.com with SMTP id ada2fe7eead31-7d2d18f1bf5so351063137.0
        for <kexec@lists.infradead.org>; Thu, 10 Dec 2026 03:50:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796903402; cv=none;
        d=google.com; s=arc-20260327;
        b=dogi/wqcqlFCKJlIClB8WNfg7IuxHliVNdwHQc2ouPo7D2t/nuCsJWs5Tei6gkYWz3
         EJUpomVXzSOEflpAUljWo+KEuoF6AlBOKvd6cyWCKu8/D5NOX5GNom7Iw22gyEo5yH+K
         5gpNUjPUm3TBZWdqlSXzgweYmw0g9BPa2P+PoC+1GQ3hrltj/q3o8i8CmuFYK4wdVWyf
         Xk4LWxcKml12VEaBBvPekxkIweOew4juV6GGz2ezj4Gcw5Az9QdqVycsxzuN5/CZqo0y
         JJvftaMGouuXZbx2PiaXSs/0VhqKQCDBwNV6djN6kkB4cDCZcZe8tko4IHYUr96boDWq
         jt9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=v+UL2VklzEdHIgLUQwOV/jOYsTM/QsS1rlBshp9qPqE=;
        fh=REGGsiLtln/iYdlqfhzUKQinKQL7uAKG4lA9w+Tlifg=;
        b=dFTbeiFULHcFv2ZvCybUhXWoDC174GN+cTh8PeysuHw+UyOjBnynFFmwoFm5RT09Mw
         v9lYW/1cyVNAWfK6eHH7weFqmLMOqdIVwZRzC33PQfJYyhJ2sOthH5dwbNpaEmnJR6ZY
         kvSaMhQAIN63wGGpV8n9KGGmFdcfEIToTQM5bOfxC4EhrS+94HZ+BQCAgsBrTORn2Dke
         P+P1pJI/lCWL2TwqLSdw2Sp+6t8AxOInTLTJl+1nyF88moZwHMcP/O6HS0GWUFY9yNAs
         AAddQ2LFKlX/b5igI2aRk87ocvTouZVdpdZ1ySaw6AQ/pb+OpUrGLksz+oNcYURVhS2c
         BtHQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=scylladb.com; s=google; t=1796903402; x=1797508202; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v+UL2VklzEdHIgLUQwOV/jOYsTM/QsS1rlBshp9qPqE=;
        b=Q8by/aQoFym24Um79T1MMfD1khJDK5i2XoCUat7oOe3oYdRgPociPXWPmhqY74eqVY
         2FA3CrRlzHKKHUeGGew1zzsn+dYmVxtai3DsUAGHleeE9MY4GeKFAVp+i5zWCptnihxQ
         yaGul8jwr2dW4P27y+O19dPm9X0dOS6OuPoCeF2Iykyk+pjw6REbB7MbvucqMX7+F3g3
         0Vhn3uueujC6xiTcpbFI/mdw3iPp/HqCTmjJ4+9B3nH1g15/PFzHJWXUslRTOKQtuqYQ
         WYu4WZ6Dd6NuG+RM+UfsWUH/hA5ZxV7fXesotJubOym9KL/CXsS+3OPtqyo+9XVtwWPV
         5JNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796903402; x=1797508202;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v+UL2VklzEdHIgLUQwOV/jOYsTM/QsS1rlBshp9qPqE=;
        b=unVmYPPVAI/QiucK2gXGnUF7Q4K41cyGeWsaQEXTTRAA+17waf8foi9Ml0Bt1F28gR
         eL2jyL5FJzVGxbEr20QWYFnEHMXWPpNVQzac9zdjr83pTLxl81Vft7vK4NqXp9e7IClM
         TDtfkNRIU4yH1fjhJm2LYzgk/d9ihfDcLkwknuJORnX5DeT+u2WcnqaGcVfGcJj0oyVD
         bxscgfFotg5k+DRinyCgbsu1Due+gdXsX4eUgtv4SfC2vLcWL4zUKkmIwmsOKVhUJR3K
         22PXpBRGJAhj/n6RD3yhMGPdva6/CJJ3xNxd+GzUK4gBk6uqboGshyIAuP3lZWetiiL1
         Y9bQ==
X-Forwarded-Encrypted: i=1; AL+hErHm5zmmmqlhzzYWUXDH7ZqV6FeTYnN07Qz7VqZmexoTFvmZySEsT6HPrXFRuJ580c8uaD1L8A==@lists.infradead.org
X-Gm-Message-State: AB4q+uEgzOnrmkHrYnUEJiJpnPd+zIo0Dh7C+/gDlKtpZqj1tcBTYwcx
	pgywTFVc+w5zAwt31cxx6HYTV4MvrVlyfeoHfD8lxKp3ZzwAPD1qaJYge3Zn0UBA5pUtZloQuRr
	QAsv6d/IEBf11WhzpI9DMCngmYuqJm8nGvTeUIZjJuw==
X-Gm-Gg: AZFdTZcqmYS8GyejY+xjYIhDJv06t+dt++VIr6K27aIphErIAcOxO6FREMstC55fWNH
	PiuA1mTN6xBIwMCr96CesgYj3EVLvaI7fjNfmgwKUuj0Q6fOeIJ7H+Yski3KzQCSzaJzWQgEgaW
	JAwv4ADIogGuQrjhUBlpu+HSwGoAm9Kw3aVvej4e+LmJbsChagOkN6TuEdDqr7sWYvUU/VM97VK
	FxtCHoD2+9JIksjCASSuqmUZ+hOD65MsI7Yu2FDNfamPV4hqdp6vMfOBovt55PR7GG4gmjFK9pN
	ZQxowpW42YjQsmSDly2/A3YTGmibqzh2oQwKjW0JeAgail7/DmFdltdE0r718zfFzZexqyX/yIF
	zAidB8ENKVhiku3t33qpITYgP9VeRS09v+2pMZFr+ZHx8MLKaxf5EJm7Lf1Dagox3kNqylBKTc8
	q3UJ6plfJQag==
X-Received: by 2002:a05:6102:32d2:b0:7db:2cf2:cf07 with SMTP id
 ada2fe7eead31-7db4902c82amr3247063137.37.1796903402488; Thu, 10 Dec 2026
 03:50:02 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210-kho-runtime-disable-v3-0-8ea70b1b94a6@scylladb.com> <axqQpqETfz0db_qO@kernel.org>
In-Reply-To: <axqQpqETfz0db_qO@kernel.org>
From: Avi Kivity <avi@scylladb.com>
Date: Thu, 10 Dec 2026 13:49:51 +0200
X-Gm-Features: Aa3M54p3KWAdgkR2CjxDFp9rvkQ5NKV9iewijG3h6_mZkTNe9TB3fgXvq2_VbnI
Message-ID: <CAF950WJk0_qx8NOVmMzcGeP9K8Rtnhw03JOg=fJqaa-G4_1Nyw@mail.gmail.com>
Subject: Re: [PATCH v3 0/2] kho: allow disabling at runtime
To: Mike Rapoport <rppt@kernel.org>
Cc: linux-mm@kvack.org, kexec@lists.infradead.org, 
	Alexander Graf <graf@amazon.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Pasha Tatashin <tatashin@kernel.org>, 
	David Hildenbrand <david@kernel.org>, Oscar Salvador <osalvador@suse.de>, linux-cxl@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_035004_891991_B59BC7B7 
X-CRM114-Status: GOOD (  14.11  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 1:44=E2=80=AFPM Mike Rapoport <rppt@kernel.org> wro=
te:
>
> Hi Avi,
>
> On Thu, Dec 10, 2026 at 12:33:56PM +0200, Avi Kivity wrote:
> > KHO requires a bunch of memory to be migrateable. This conflicts with
> > applications that preallocate and mlock the majority of system memory;
> > they may start, but any reserve they leave for the kernel will be
> > shared with this reserved movable memory, and OOM will not be far away.
> >
> > Since distributions are moving to default KHO to enabled, add a way
> > to back off without resorting to a lengthy system restart.
>
> They really shouldn't.
> Which distros do that?

Ubuntu 26.04.

>
> > Best regards,
> > --
> > Avi Kivity <avi@scylladb.com>
>
> --
> Sincerely yours,
> Mike.

