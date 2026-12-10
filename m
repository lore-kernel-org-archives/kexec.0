Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED3BF606A32E
	for <kexec@archiver.kernel.org>; Thu, 10 Dec 2026 12:24:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NYOs2HUR;
	dkim=pass (2048-bit key) header.d=scylladb.com header.i=@scylladb.com header.a=rsa-sha256 header.s=google header.b=n62MZx4Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fBb558rXkndnzlczXLol5nthR0EDfAzYD8mvQVLRz1I=; b=NYOs2HURy+dOLR
	YZffeaeRaJ2KeKcPMUNdCiGPIqHpre2RjMy2LunTIvWO6e3N6pkfy0jfw39uFQyv9kvQXxFjP7bzD
	6YckPERkW82T5iAEGnfj0IAOSF1F7yQehgYZz7QwjpCmZ/wHOTch0ywEl0omhTCtGNSsKmKxLgs9j
	V9eYeKIVyRtOmvYPIQxyf/SDCjxZ9qOlurREIake/bB5ePVTqqOBUTTZw79JWt1JmYQDkNzyGIpFN
	wzQL+pmhpwZNSopkefhaXoTFMXRfu4sXKs30DPd2ys3K2IJyjx8sE9CH32diqLvZ5hA08qvecnppj
	G3CUTNkoVMtYUVUdveMw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdCi-0000000EynS-2vy2;
	Thu, 10 Dec 2026 12:24:56 +0000
Received: from mail-vs1-xe34.google.com ([2607:f8b0:4864:20::e34])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdCg-0000000Eymx-3Uyt
	for kexec@lists.infradead.org;
	Thu, 10 Dec 2026 12:24:56 +0000
Received: by mail-vs1-xe34.google.com with SMTP id ada2fe7eead31-7cc3eb09dd2so688705137.2
        for <kexec@lists.infradead.org>; Thu, 10 Dec 2026 04:24:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796905493; cv=none;
        d=google.com; s=arc-20260327;
        b=byNkb2I3ZFaDRmCc/TrhhwMGZzDptV4OLEEUGYdQLVEMwPlmFm5X7iEuhJ1OKvL17s
         HFSWPW8h6mBx2aKrJa7m69hsjTtbbHUlcgQI/05tVjyYoJ+cWduFLcRAP+1XNztoWevb
         kCScVmUDt5JhVXrT14KqZhOu+HYJ281oCMMYx243YkynVWE/2D5FAt7HWBS2rtcUVPAl
         6LDM00iWLxKN6z31zdCUrJxfY/XsCCuymJxY406C1URyiWcqvLXJnxzm3zQfYqGbd6lb
         0q+JVEcG9blMCRLpRa0AIpGc7S875ysxe3pfHB/q1DlBZpMXWc3bn5Lpcf6hBf/5BVJH
         GgdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fBb558rXkndnzlczXLol5nthR0EDfAzYD8mvQVLRz1I=;
        fh=PK7UW21NG/1iUnaxObIM56lyza2j5KFs/+WA/KJ2pnw=;
        b=Ik17xYTWU+fvgZqH6aYe0NRhb7PNPxMMdH+QJhKp7IAx36MWaVaU5IbkvzxSiHafWp
         z1EA+3tJ+H76tDNYid3N9ARqGjusPP63E1GDQJPjKAv3n9ExOa8QGjNeXxN1GvFz4QhM
         U1FerkgjKi53fxM7a3jdrBfxYnrNiSmWtuZ+FkVVKeu1itrKwIG7t7jbYg1fhp5AI4sG
         t3yzb6uNH8RldN6ogvsKnUqSCUeF8Fn33acFOv5z5fiX8xL2HXRYQ/yUd+WgO9vFZbpw
         oCUZ6qOrVKXTQlwIgX4zprrd9p6dqbbZVLhjkGDURU9aGeoXkQEvBh+qUxji6IKnBgJG
         nOJQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=scylladb.com; s=google; t=1796905493; x=1797510293; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fBb558rXkndnzlczXLol5nthR0EDfAzYD8mvQVLRz1I=;
        b=n62MZx4ZIptei0zPHAI98ktiQimV8LQf2cLcHgwrH8dec+IPfi2TW1LdCWeb6UmGZJ
         axkvHgECcRoQSCbJlAIFjm/YMZcZt7fSxL1MNpmarQp58gdMncL2oqb0t4VKwT/drkFt
         8lb3KBudLrKkDRxorJID4WoNw82dWJoqvbZtOeVcaaPbdJp5d+VaF11zcRg+2p97DHId
         Mzt2NhsNpvTfOe90Bct6AuT2N6NAIged4Ad1u7tIXZCvUYuneCVauko0hIxElTSMIYrB
         trbXmMj07cIl+fpgHLi1CzBmYwe4iO9TCiUnBPL6WcjkvNGn0DQsdgsEQjASRR+0Mez2
         aQGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796905493; x=1797510293;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fBb558rXkndnzlczXLol5nthR0EDfAzYD8mvQVLRz1I=;
        b=oMLHTkh8e52ZbTy0K8TLYyjVJgNhlyybS9NNo7uzjJY4jm8vjnutVSzxIAm1qPpNvA
         mnZ8mJkV7uhPU1d03DWZkwN2dxpUli62cLymF1TjLh5lgULdWXUDGd9SNqzFXBj8twCV
         ILpN74A3q0c/Q19eklDrR8qTz2EPr5emnC2cpGe2bPbFvcSsxYTmk5WbHwhu+j/daSln
         69iXoCuespXy+/dOSAWuoeB0+mdkk6+5L6QheMBAUs9faBh/Z4ajMekIkNtlKqBLMuVc
         D7qWCXnVYGHrfNUSXUSW0bwv3qUBV+EINguZ4zYg7Yg74Hfu0BUXWsOmW69McQ5bRRpS
         Pv7g==
X-Forwarded-Encrypted: i=1; AL+hErEqydFyU2hxC9lUdYUolT9B7Kf26+fyw7g3ooHP8uWh+nedIhX5QFDfgGjHEAi5uUdTc7CGJg==@lists.infradead.org
X-Gm-Message-State: AB4q+uHCCBA73VeSSgjiSIAQFbw9U9jLJeZ+u249SDnkjSoeKuhI3GOK
	TW/6ieYzyZHAd37+17JRbQA2lBBC274AQRitybarHyRJlBJNy2O3QlgNgga8SkhXMAPvi2d/kwa
	SIvXCQWaJXLR375+LtDZ48I7sCxmL4kWpAuqu19/WPg==
X-Gm-Gg: AZFdTZdvZMWMWt83Z7jODSCZekdfK+SL0kjgzDW0ozHyQdln+5IQUa+ocoVtF2+u03m
	2AMJQMbnW3on0zwO9fqnZSyrRrbg0XYw5pGoesSaAs9PhHIlqDVgUst1Nare2HwxYw05O8SytMa
	77Rf6aAiNa+DrqBYYJWWMaEfQLaEwjlqAGZjYXHVpD8UgEYekQZwA3CO0NNC2Oy+dZ4OUXP9ZcU
	h+gXI5cLU3Ea/p1WaloFM+a7ijKMdaQn4yFoLlfIca7C/pr02eBObi4ggsiw5xiOHaXMr9KCGKN
	GwZwqJZEkChe0CcpILWbRqO+B3QGr25SdkjRYfMWLu0d658Uf3nAnRSIcZAHYEz7KLCLgMXh/gi
	ttlth75UEFOOkaT6VkklvhXXf5Dnl8UJm2Pv5eHL/UFVZuO3JajqH1oqRDG2r+EDp96Hodo7S/m
	ZXLWcOCUpsSQ==
X-Received: by 2002:a05:6102:4191:b0:7b5:4700:3a6a with SMTP id
 ada2fe7eead31-7db49030c30mr2996317137.26.1796905493225; Thu, 10 Dec 2026
 04:24:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210-kho-runtime-disable-v3-0-8ea70b1b94a6@scylladb.com> <157a85c7-0742-4ac8-94aa-4d2ce64f4db1@kernel.org>
In-Reply-To: <157a85c7-0742-4ac8-94aa-4d2ce64f4db1@kernel.org>
From: Avi Kivity <avi@scylladb.com>
Date: Thu, 10 Dec 2026 14:24:40 +0200
X-Gm-Features: Aa3M54pJQl-9fNjTgp8KlDxxOXE_9f-cSYrkg2CTPyp15JQEIrRSMFxNFQsgUWo
Message-ID: <CAF950WJO-8gKZk7cA8MFsnj0oBVRgq3E641GSOKeVg9fnc_3mA@mail.gmail.com>
Subject: Re: [PATCH v3 0/2] kho: allow disabling at runtime
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: linux-mm@kvack.org, kexec@lists.infradead.org, 
	Alexander Graf <graf@amazon.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Pasha Tatashin <tatashin@kernel.org>, 
	Oscar Salvador <osalvador@suse.de>, linux-cxl@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_042454_884051_533B63DF 
X-CRM114-Status: GOOD (  14.84  )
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

On Thu, Dec 10, 2026 at 1:35=E2=80=AFPM David Hildenbrand (Arm)
<david@kernel.org> wrote:
>
> On 12/10/26 11:33, Avi Kivity wrote:
> > KHO requires a bunch of memory to be migrateable. This conflicts with
> > applications that preallocate and mlock the majority of system memory;
> > they may start, but any reserve they leave for the kernel will be
> > shared with this reserved movable memory, and OOM will not be far away.
> >
> > Since distributions are moving to default KHO to enabled, add a way
> > to back off without resorting to a lengthy system restart.
>
> Find a simple way that does not require any core-mm changes.
>
> Like using a cmdline parameter. I know it's nasty, but so is having kho a=
s
> default in distributions.
>
> We won't hack around kho problems in core-mm.

I posted a v4 that makes the release an undo of the initialization. I
think it's cleaner. It does however add more code.

>
> --
> Cheers,
>
> David

