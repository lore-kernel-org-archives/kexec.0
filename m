Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C317606A329
	for <kexec@archiver.kernel.org>; Thu, 10 Dec 2026 11:59:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bw1paMFg;
	dkim=pass (2048-bit key) header.d=scylladb.com header.i=@scylladb.com header.a=rsa-sha256 header.s=google header.b=erEBoTrk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ziRZRKVRwqNntLNOKQokvu6Z6Y4+EaAILMh4BUAbSb4=; b=bw1paMFganSdUA
	jIu2niweVYaj+PW7ZAJEjXnLah7VMyFQoTUL29lKElUpahwXeRRdCx5tU36jTrLOYPGrvOtlIW5LL
	WJk3CznmG2jA8iyOPXlhEOwP+DmhE4yLC24Pxxh/UkupDJ22SF1t/oBLG/BgicM+zAc1d2W+oGEUe
	5/3H8zHgBiXPm5ekEcPRXFHoalQYoOkpwit9j4gnIt7X+ih8IsJwOBPlvMlD9lAbBQtu548JiURpW
	kZfl4+EF5rtI9vj9mJr4iuaWzxKwuclQ+6M84LfWnGu7U9WcrQOmKEMEhN0HuL5QrFvmzklAOx2Xr
	h9CK9sjme6DpEcOYELWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcoI-0000000Etze-3bUk;
	Thu, 10 Dec 2026 11:59:42 +0000
Received: from mail-ua1-x92a.google.com ([2607:f8b0:4864:20::92a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcoG-0000000Etxr-0omg
	for kexec@lists.infradead.org;
	Thu, 10 Dec 2026 11:59:41 +0000
Received: by mail-ua1-x92a.google.com with SMTP id a1e0cc1a2514c-9a103509210so432131241.0
        for <kexec@lists.infradead.org>; Thu, 10 Dec 2026 03:59:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796903979; cv=none;
        d=google.com; s=arc-20260327;
        b=Lg+VzN5N3gpYTBkm/YwB2nBltBqXGOe+ecU9rJyB3KfpnTVid3MeftAB7ogGsQ66HO
         yPkgm8HQUr1RzgMcmUtih7gtl8CmgOidzFyg351xLZrXYW9fnC3SMId/pUk5X7IS6NEU
         06LvAMeTs8BWTHCxptMheCnGIRslZhJiT3rgwwqVRk0aS5+sqgHJQpTazczqh+hkLWjE
         b/f6cqs/OFWXSlKreNMYqZgp2+kEXbBTq8gkOiajOMaR8cK7iKud8zI1XC57wVAMHUy0
         atoBlJVRyTp0ge4doOyP2coaHA1xVcJ2b3PBPQ9f/bkRC+YJtLxv2xNP303eUoENCO2g
         tpzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ziRZRKVRwqNntLNOKQokvu6Z6Y4+EaAILMh4BUAbSb4=;
        fh=28rSwh+/qS5TqR0pzEG9TZJgMdUaFTNN2BM2F9aGwLo=;
        b=qEHuIr0Wtf5R3CDbaMVk2IIzgOawi/B3tPjJX5EqKBF53Qj1Mx7/WByq/4icfybaS+
         KKS5bnZAG7vN7vVyqmXVZ513wyLIktFocRWt+eTc2mZOjyfNNI6HekMMLdh++NRWoMYy
         eTtubafsz+YOTVMm27Rkse11CK9nP136q73E+UPCq7th8pILBOMcHv21qsdr6TuhJR5L
         +oCMI8JwsnW4xhWcZxS5uqksS7N/WeQmYKz8G8LiblXzG9nE7JoqFTpr6YkgQ1KD6uWi
         Mnc8Q3BCuqhmxbKRIOa8EyvbWLwNpHXH7/Y8MRuc+2OadiCB915WqXlhZBHOG/X9IC8r
         LFGg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=scylladb.com; s=google; t=1796903979; x=1797508779; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ziRZRKVRwqNntLNOKQokvu6Z6Y4+EaAILMh4BUAbSb4=;
        b=erEBoTrkmwbfndLuj60LhtSF8TUCrCdzb/01SCefXgz/0WFYD2npKJiuG35iWZ/gG6
         gLxnaulvjCj0fu02dhgKIh24X3zxIwa584ey+xX1wPWP0zhIOAwhn+yU8ZWC1FmCO/fb
         xd3ugzf+XKeFO6aegSpcXhtvvszXrrOcecusk9km808SgKXIDNnWL0dukY/P+ikhHsEL
         1p9L2NzrE112Z7GJNu4CgTKU6Ht1VwxyKEcRxJwlgQc2TsaLB7qmXjdvvrAq09XHLYHu
         N55pFl3DnvD0mHh+3r+lk4ePYddsopfPO27FWaNiWz9oHKNWLTwAsA1bt5Cy387CREYZ
         ivkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796903979; x=1797508779;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ziRZRKVRwqNntLNOKQokvu6Z6Y4+EaAILMh4BUAbSb4=;
        b=PB+G+zykGicNYE5vWFJB1AMss8Cxz3C/iPq53hqlG2poSZfONtO8u1lF1/wwxjS+Rq
         oMTEqrC0xwvMJl31kqFJqNEzaJY1m6juuWZgsjAMGvuFwiQAvWLOcGzSDoD26jPMPYmA
         XpNwegNeXV+HaHE37lc6jxvjxAd5gBjWZ2aMo3m53wDVz2ZwpfryntIKHqvrnAx0qoGH
         CqJyoRozNknVQBOuE64ejRwDjP+dxmhEubtAVdTl6mCnkbb5sabeXpkCGNUFJhnse32w
         WH+CzZB2csvmrpG2nbF0xXcRjxyGiIZeBvdjD5mB++8aU5lILSM9jErJ5ieRTM06Qxe/
         DFsw==
X-Forwarded-Encrypted: i=1; AL+hErGeqFmXy/Fc/cPcpPLw9ZzhfFthclTv5WHlq2yc94V7sglz/jPxsoTbAGjAMYrGMnKhrZCk5w==@lists.infradead.org
X-Gm-Message-State: AB4q+uEgBCS1wd5IXkTi37DQagwLLi6l+r05QBsMjtlsNXNG9nxOYjSf
	mwJ4PsghQmjUppOF5B8Q+ljaNrHelaMXBk5mQ/6//nh4N32W62+V1lDKhJxPsRwrviQFGiMa4Pk
	dmFF7LmYyJGeUyPN83quAZ+FMKc7Zx5JDPl/lAu1VIQ==
X-Gm-Gg: AZFdTZfI5VdrDbCyTpjIpfhXCXY3t0Du+c2Yu0uO+5BkJVggnAea3xccPPPgIxINJoI
	YC/nUeX70PzIfvgMbCizkpeltH4jVt/81JNBPq6tQuYr3dOdqNa9eE0hpQKnmcSIKzVfIi1knVI
	ppCdJxqbF9cP4m3N7jh04S14S9Sk+2vMpKBxdMNMHsMBWtjRLP7ub5dahP9evLa+PIQmTSZFFY2
	3xIEbj9FWVVU1Gn4yAz6AZAZtKP5vNz5Ueb24n6NUKU/czmQ7HN1wqesNYr9V93mcuRJknERXt3
	Ni0chXTazpgcvLqsxZK708BA2Ohl1Uq4FIkVd8MUGHcAtwgL7g7vQpj3VBprUafV2mIRsqdtx1Y
	UkyNqNwUWSIYe96+/hyPUh/prCBMovY2I0qk7Z1SjmrR4BNTSosdPxsJ/UMdfHJXmp2hV5PzY7M
	yBeF83AvKFiw==
X-Received: by 2002:a05:6122:e16c:b0:5f0:4596:8a1e with SMTP id
 71dfb90a1353d-5f0532f61e3mr2982556e0c.8.1796903979003; Thu, 10 Dec 2026
 03:59:39 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210-kho-runtime-disable-v3-0-8ea70b1b94a6@scylladb.com>
 <axqQpqETfz0db_qO@kernel.org> <CAF950WJk0_qx8NOVmMzcGeP9K8Rtnhw03JOg=fJqaa-G4_1Nyw@mail.gmail.com>
 <axqS0Bl-G4h1fyn9@kernel.org> <CAF950WLGzeu0xws=AyGgYJb6VL2TUNmNPCrnnuCjZ04M-AfAjg@mail.gmail.com>
In-Reply-To: <CAF950WLGzeu0xws=AyGgYJb6VL2TUNmNPCrnnuCjZ04M-AfAjg@mail.gmail.com>
From: Avi Kivity <avi@scylladb.com>
Date: Thu, 10 Dec 2026 13:59:28 +0200
X-Gm-Features: Aa3M54rKECSThFLD5zpKh94qNbV7uJqwtYYM9-P1t_X9hLw3dyQgIO-xUOuoPmY
Message-ID: <CAF950W+kz_-OLRD1Q9UcJsK0LvPo5BAwDU-FO6zg8xjY0KBddw@mail.gmail.com>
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
X-CRM114-CacheID: sfid-20261210_035940_252943_9FE69B95 
X-CRM114-Status: GOOD (  16.96  )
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

On Thu, Dec 10, 2026 at 1:56=E2=80=AFPM Avi Kivity <avi@scylladb.com> wrote=
:
>
> On Thu, Dec 10, 2026 at 1:54=E2=80=AFPM Mike Rapoport <rppt@kernel.org> w=
rote:
> >
> > On Thu, Dec 10, 2026 at 01:49:51PM +0200, Avi Kivity wrote:
> > > On Thu, Dec 10, 2026 at 1:44=E2=80=AFPM Mike Rapoport <rppt@kernel.or=
g> wrote:
> > > >
> > > > Hi Avi,
> > > >
> > > > On Thu, Dec 10, 2026 at 12:33:56PM +0200, Avi Kivity wrote:
> > > > > KHO requires a bunch of memory to be migrateable. This conflicts =
with
> > > > > applications that preallocate and mlock the majority of system me=
mory;
> > > > > they may start, but any reserve they leave for the kernel will be
> > > > > shared with this reserved movable memory, and OOM will not be far=
 away.
> > > > >
> > > > > Since distributions are moving to default KHO to enabled, add a w=
ay
> > > > > to back off without resorting to a lengthy system restart.
> > > >
> > > > They really shouldn't.
> > > > Which distros do that?
> > >
> > > Ubuntu 26.04.
> >
> > It feels more like a launchpad bug to file.
> >
>
> Here I can get my patches rejected as too ugly. That's a much better
> experience than launchpad where I just get ignored.

And what will I write in my bug report? I don't know the reasons you
think distributions should disable KHO.

