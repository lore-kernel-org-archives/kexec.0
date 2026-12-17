Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AFD060A2601
	for <kexec@archiver.kernel.org>; Thu, 17 Dec 2026 14:40:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rVFsJNlk;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XcMHeVJv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ydL5w8uJxKR1WJ8Wk5FakTzAm11wgH6veN/fOVBEl04=; b=rVFsJNlk/Nj8CF
	QssnULUAtYmFDY/MYtgXPladGMtuRKWqtuC60diGegHhE00xK0h6GaXFlfr6eR78RArxn7l27anan
	0AzoeTd3+bzFXyyHp1u0R8W7m6QvHLmNe0Ds1fuW189ep4oNnYGOQzC3W7bnOxeX/ZE3FQHxTf41n
	Nk68jTph8H4aQoEquia3UBmyFYVa188agbOZ0nyknvoQsfFRBO13pzGYqWZmCJ0gE01gqCzUySwMx
	mpWtHtzF+5NeRaSDt20HESjnDzVRHgohsKJAsHn+JmqGnDqNxGvUNTE6Ttsyt3HDqgTIl5R+LCD95
	NxEQqbRWpHmOzU/ICGIw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCen-0000000H6bV-3CHu;
	Thu, 17 Dec 2026 14:40:33 +0000
Received: from mail-yw1-x112a.google.com ([2607:f8b0:4864:20::112a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCek-0000000H6aZ-2fvk
	for kexec@lists.infradead.org;
	Thu, 17 Dec 2026 14:40:32 +0000
Received: by mail-yw1-x112a.google.com with SMTP id 00721157ae682-8b4d26094beso7183027b3.1
        for <kexec@lists.infradead.org>; Thu, 17 Dec 2026 06:40:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797518429; cv=none;
        d=google.com; s=arc-20260327;
        b=qaYCr8VLk2OkHFXqbGmfLQMsJ7OC8kdUnW7p9g4tbk7zEmiFP3R7FQnZddl5wZoqKj
         H0ayyFvsH+C72QWUc1vChp1dTm9khX7RV+DG4AaDki8MOOlQ5xOzMn6JgmYMEblm9yZ0
         xzO33l5uVN+wwPrKZrY8zzZDH6tvDHAL86ZThx59P2yoos25tibUMKu93WXj/3o4wGsh
         wg9EMK0JVIifaCwurcjby+kzaByU2tDsHc7fkAft3gDqjziTwzsTrq+A1Ggt6LHPFr9x
         DY4Vy1R9LcKubi+8Uev9k4PwQYBkZ2WK0R33gXZR6oOw4tRXTetnm556dZYYNMkLk1PC
         QK8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ydL5w8uJxKR1WJ8Wk5FakTzAm11wgH6veN/fOVBEl04=;
        fh=KO+kZOy1LqdXNSyHFH1uXavGPjGVKtuYegCvYSJdiu8=;
        b=KgwRaquXg7Qnettinkd/jDO9GhB0xbThTdsG/xUnP2Eytaw5PWZvCdWDI2q/QVKF8d
         LYZQP8eUHCLOi3Se6Z2RASklQ6l47tTFbv3JD9+GgC1kFgZ5J7y8hD7R2hVAmgfD/+YX
         K/BrUj+eXVcJLyJhW8kUdHLtYYkedR+B9VtfyJD2Hii0/KUzZnvMlX9JETHKYME14583
         MP6SLLa6+IYUo5Hf6gh7ppETSxhACRovR3pqjQBfUG38cxjODpG4Gp1i92kj2y9VeobD
         grcFK0lcB1amRCHHaiPQXCerc/D7LwdwTJVwVezq2WugyMtXGjHpLwVRgKgAxLvcGmcT
         7KCA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797518429; x=1798123229; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ydL5w8uJxKR1WJ8Wk5FakTzAm11wgH6veN/fOVBEl04=;
        b=XcMHeVJv4mZ6D/UhsQjDoxmfYQFfW1ha53b+ipAVICWOsKgt62eHuyYwnNP6LrRwjG
         tFJXjvsbsHJ2X94N81xSRWHZTobU7UTXsWIFHfNcyqcqLcWgAdL+aYXvsgM1W+DmUUiW
         FAAt/vyWPhfKuYs+7T6rrEQQqtFIHZDSgSKD5LBMmeHjwvrmBIkdeEGdwhSE6mqz6sSa
         OUSHb9p6df/GtVeRJfoAZ11Fof0rFtwaftJNiDjNkHPLlJhrCFrWghdsbhIlyjgcVsl4
         6/H+6MhFVwqMLQmWVphhu3dqfS6wW6iMur8al3VdvcPpHiepI3N+pr4XgwWwjMsWe8Qi
         QrGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797518429; x=1798123229;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ydL5w8uJxKR1WJ8Wk5FakTzAm11wgH6veN/fOVBEl04=;
        b=a0bBg15+lSisGx9nVQpfQ+hvREyar+Y0fSOBvL0uVPcj1OTjJhwREdxSAj9m27URWC
         eR3h0cnvdtAyR56TMkkIMw+4b8u4ZOsn2U8Hao51El/MG0HZR/mrjD+m6+rmOPctjiKb
         CSIqWnSpXOw69Vj40hzMfI9xsVz4eMLJVp9Z16/mCSf/tNgL3BzKs7xoty6Vdo8hjv17
         0vbHlduLEtbC5oU9WwDHGHGkrj85lnX/hGjaF3AdJoi4p9R5UoErJrnPAFmYkzMPR9bX
         0fpK1vzv29vNfzmScLMKjFkEHh8glHsOemkmP66gQSXuTqe7Gx8I4VlhgDxFC7DyTMkz
         JXsA==
X-Forwarded-Encrypted: i=1; AL+hErGCHz6fVbV71aH7vsMrLV/R9WU6DNUn41FfZ2d9hOWDORKCoLnkWKrzFZw0yuHRgwf+Kjoxgw==@lists.infradead.org
X-Gm-Message-State: AB4q+uEXy/9Md/6yXmE+VVIoIWWkV2RwtBYHVrAvurhFQ07d25Vkmbim
	gYIoQwssXGzQ/Pz6aFnSwVftrFFcqZlPZMEIypaSOAx64hC0EDgumL2WrFxNGj83JjrkNKz/UhN
	/Mi0bYt9X1kusiKgZQ/2ilaho5ln9FX1gMgMH
X-Gm-Gg: AZFdTZcFQXq0yb4h//SyKx4qHh1/FeWFlT3u9COSTb854k/+9wv1TbtxTRgyBossp03
	Do6DxUyd1SEFoa/YuF+7aljw9YbjbU3RVIjyFbnYwYBElf6DNEFwYuElmZHf0UgarJdp+BeyNYy
	2EQiBQqaKClHWFztXhMP+frP506lwLXhotrj0DkvssR4JgxlisdMvvu1XHhZoDkTXpYK0xUBLMM
	h95W/r/7tJNnXLrYpQuxn9XMMg9sAlr98heJSKvzSbGPcy6/CWQjvss+qz776JeKojzkHcLePgi
	npgfegABAiMviiWicfl3JGoPTpYffkUZGkBSouJNLWrXklMffAJPM4DTHBShL0An9tfVSJkZyBE
	+521Bb/1O7gPNgU1X/yY0zL+IgPMIQj2wrBHitJJBpX9s+tdu3ooKWeorhkp2tFJebYvvlf7ch4
	Xw/xgdwhl9WXCCNDvd0EDAz6VWJFB1avadX7LWXgc44loWS5k=
X-Received: by 2002:a05:690e:419b:b0:680:b691:4650 with SMTP id
 956f58d0204a3-680bd4b1ac4mr786223d50.44.1797518429018; Thu, 17 Dec 2026
 06:40:29 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214174009.95841-1-ekffu200098@gmail.com> <5e1231d2-6a28-4d34-a607-b09a51c476b4@kernel.org>
In-Reply-To: <5e1231d2-6a28-4d34-a607-b09a51c476b4@kernel.org>
From: Sang-Heon Jeon <ekffu200098@gmail.com>
Date: Thu, 17 Dec 2026 23:40:16 +0900
X-Gm-Features: Aa3M54oZn6ezfWAjLkma7_2k9netdSzeRB9AIxPoF8lsAAmd8p_Au8lvoRVcUNU
Message-ID: <CABFDxMFJs1_JT1EYD84ZmhV1pi8qUs9hGbGH+GdM+bXK2GtWMQ@mail.gmail.com>
Subject: Re: [PATCH 0/2] mm/cma, crash: fix wrong reserved CMA size in log messages
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Baoquan He <baoquan.he@linux.dev>, 
	Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pratyush Yadav <pratyush@kernel.org>, Frank van der Linden <fvdl@google.com>, Jiri Bohac <jbohac@suse.cz>, 
	kexec@lists.infradead.org, "Liam R. Howlett" <liam@infradead.org>, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	Michal Hocko <mhocko@suse.com>, Vlastimil Babka <vbabka@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_064030_685754_143390B5 
X-CRM114-Status: GOOD (  12.90  )
X-Spam-Score: -1.9 (-)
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

Hi, David

2026=EB=85=84 12=EC=9B=94 17=EC=9D=BC (=EB=AA=A9) =EC=98=A4=ED=9B=84 11:15,=
 David Hildenbrand (Arm) <david@kernel.org>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=
=84=B1:
>
> On 12/14/26 18:39, Sang-Heon Jeon wrote:
> > Hello,
> >
> > cma_declare_contiguous_nid() and reserve_crashkernel_cma() print the
> > requested size, but the reserved area is rounded up to
> > CMA_MIN_ALIGNMENT_BYTES. This series makes them print the size of the
> > reserved area instead.
> >
> > Patch 1 fixes the message in cma_declare_contiguous_nid().
>
> IIUC, only patch #1 remains to be picked up, right?
>
> I'd do that after the merge window.

You're right. Thanks for the review :)

> --
> Cheers,
>
> David

Best regards,
Sang-Heon Jeon

