Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79B27606A336
	for <kexec@archiver.kernel.org>; Thu, 10 Dec 2026 12:00:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Fi7bAwNa;
	dkim=pass (2048-bit key) header.d=scylladb.com header.i=@scylladb.com header.a=rsa-sha256 header.s=google header.b=WJ7ycI+E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mQJ3slmuPnJvVQY6ABO6HgopDDKdRxb8KesBJzdPO6M=; b=Fi7bAwNaRXLYVm
	0B9dDIKDZhdDGhDjUznFNLexxFj2FZ6mBg5BoNwXQIQgf9yk2eaniS5WFXMqzlUqKfLevmJhMpCjc
	8HthtmW4ip/EnhqqtCDry8QdcCO/AzwMPYQQ7Jhtw0MYIZKfq0EGrQReGju02B+ZeqsMecncYR6jm
	Q7zyOo4IC9pbnSGUsf5SwTwW8it32missp4sfAGQeR4fVDgPbOj9GfuruWjlXWz8c5Zf0pGMZrSpG
	J2QDU5/zhNgftkAs6w4P1tRRI23Ydu03KmbqByHxi+XvNYk62X9fd5EA4Q/X1Z4z105dcQyQ+mo3m
	6kzBifePyi+IVv7r+Vgw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcp6-0000000EuAo-0JI5;
	Thu, 10 Dec 2026 12:00:32 +0000
Received: from mail-vk1-xa36.google.com ([2607:f8b0:4864:20::a36])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcp3-0000000Eu9W-04pu
	for kexec@lists.infradead.org;
	Thu, 10 Dec 2026 12:00:30 +0000
Received: by mail-vk1-xa36.google.com with SMTP id 71dfb90a1353d-5f02470d653so149684e0c.3
        for <kexec@lists.infradead.org>; Thu, 10 Dec 2026 04:00:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796904028; cv=none;
        d=google.com; s=arc-20260327;
        b=BuPg/FRnLM9PfWzVseg14r+gdGcTtMukIiStinsxrkQGD8lp9svnW9vlNtBMW4O1os
         j8C4B7Np1m0+s76q7W/7W8AKydUHU+57GdtFeZdBS+K06dskG2WOmIMY5I3Wr0LdwvHx
         7n6awbLJ7WlHgQOfJ7evo+NztwzP53OXMiA8qdCI0Ha2EK1XISBoQw9lw90/JuOGb1j+
         ywu3gjw+8faaaNZFNWuBkFq+y/kzEgcdb0qinOpI951bFsh7EYUrNUUdJBK1+2Cjnm2x
         e8sj6sLpa/RW7ag8OkMYGlSaRFH6O6m9eiHMvR/Zg59lUv+Th5AfobXvSj3ToRv1ezxR
         cJTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mQJ3slmuPnJvVQY6ABO6HgopDDKdRxb8KesBJzdPO6M=;
        fh=iK6+LqjfXlfffkX6TJxEoGb5gOq3ZpMFTQMxCgUtv6I=;
        b=p8AaKdcYIFfmlwu68/B7/5ZwYfL6A+ctVJ4Ztgw7wsS724S9zceWnxauKE/UNhElf9
         5OzP2e20pK8J5cvFitPFloyImynstppnHcCJhVjrpheNk6E/RDOmqyIqP/LP1avPxHZL
         ZDSCuuyxvmNwhU3LCbXowMQXbTXAQC/D+KuZYc8Z2/lgHhgB4xZ1NHQ9BvXZGwqSywaO
         JyBzZCol5XKGN/DrjzPRrt6vIUR+8p7Vxi149NSi78mS0gbnX779dZzMYmc/+PiEptuB
         DXeE1CbxqmsuwBxDrY7DWBWFNf8ESNGyZd7p4sG5UOJAZqseHA+5AeFiuCWp0BjKmep6
         mZTA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=scylladb.com; s=google; t=1796904027; x=1797508827; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mQJ3slmuPnJvVQY6ABO6HgopDDKdRxb8KesBJzdPO6M=;
        b=WJ7ycI+Ewf8OCqLHs01/anAAyfIWJXxck99AVfHg5ABcrosNxoHTh83jbgnfxxOefh
         4jgI+//BD1H85F7dgPXwd5tukUyEGsg1iTulxayNedtzjpB/XU6OKY6UBK3oa4lFWbrB
         m1dOlOky9a5mlM/zW7iF2fmcd9vtTBQXLob5G5K3AEayOaqAjs5LDtpiAGgopURJ9EI9
         kM+yxl23VLNPhMZZKyQhNLTzcaUXuTvrBMEVPe0KboOd5p7E/ngiq5lX2XVJfEgahxZI
         BSVJ3M+Gk2T6lwl8r81VvU/eMZ4nX02GPWpg6lYMjDyNacLaZQPBKmEexdDwJoPn+JwU
         sZxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796904028; x=1797508828;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mQJ3slmuPnJvVQY6ABO6HgopDDKdRxb8KesBJzdPO6M=;
        b=kaNYbxohlL2m84nWHUva67UsefwXKrC2WRgrmaS0kR7WXUXE0/Xl9BhwOF3YYTuyLz
         hN71ld1h4UI/QnKSMCvnbThPEJx3LbDN4fsQY3v26NThe/MTah3ytqPhHGHKfGTTugwH
         Qye9NagwRRNuTTjvHzORdVlrQYONPcXnyjkCIowEUSEzkihLpiAveH5v8PGXLcFSRvsj
         jgSp0YtZErBAFOZqX8LoozJF10zUrPTxYkuPVOjLs7oG7QmZKTsf2uYwZxYQ6A8e1UjO
         a5cJP+PK+XdPbY3rbgIqiR8ZHsfwntvNfaUMQVLtnOlGjBJibgo9LagMPqPrTir87IRL
         k7HA==
X-Forwarded-Encrypted: i=1; AL+hErEodFDrCA5irH1iCO4Wbwtc06t95tD6pT69NXsbOLCt1VFvG+D1vlilWL7lWErSvk0FRemDgw==@lists.infradead.org
X-Gm-Message-State: AB4q+uGbHv1qlt/uXs8lUGOGxmZ0E9nivzSrDIeAMoUQG2XSaINPst7u
	WSzT4aLbNKbvoW/u3ZM9srUVBSLjCjSoAjSLkrI70GcxF6qX3z3J5/1rEjIqfK0L8DtPQMJVm+Q
	X095GliS3Foj28yxRcpdSfS9CV+yj2O9wM6WEdD9Opg==
X-Gm-Gg: AZFdTZdbRvYwq/ZkRH7E1AuG/ku1p7bK2z91/x2bpVWCry4wAqe+HVYNs4qm8BuM+/h
	LF1dJ/1huwYBBWjdx+RXm9KktSik/9zHsAckT22Jz6MI31sTZ8vYXq+WXqohTwSqmeKrA1VD2W8
	GKF6fyQ9Yx650AkaHbpap8C5zVxa4ZDxTm1nfznphosJAN2PsTR42Hk+ORbJ9gRlvvambxV3NsF
	Y9LkVxo9KHuhOdEyhutlc7KA3/7tpCiDi08OonMNqlbU9MwHY1MdqcXYCc44DSRHXFnTEtcmHMK
	UUWC6svtu8fCYkCHgu4b3Avt2KcwnWC1eoIZOS/f8bRNa9u7bsOj4h5/ND+vorFB1VwISG7+EpD
	QjAq5li8K02nPJ9wy9ZhmyD6m8qgtWzKW21w1TaOh9U3oK/I09KXHX3s87OJYj7DJzumsBytRcr
	9nxVcqf1+xeHs4r8kF2OtRkuaYoIlajMQ=
X-Received: by 2002:a05:6122:310c:b0:5ea:dbae:3cb1 with SMTP id
 71dfb90a1353d-5f053337368mr2716409e0c.19.1796904027606; Thu, 10 Dec 2026
 04:00:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210-kho-runtime-disable-v3-0-8ea70b1b94a6@scylladb.com> <157a85c7-0742-4ac8-94aa-4d2ce64f4db1@kernel.org>
In-Reply-To: <157a85c7-0742-4ac8-94aa-4d2ce64f4db1@kernel.org>
From: Avi Kivity <avi@scylladb.com>
Date: Thu, 10 Dec 2026 14:00:15 +0200
X-Gm-Features: Aa3M54rT6CpOAfoDia5N-ifbC0tYgHowmFBV9-fGpX0NnvMNJvF_0Ng-d_fRcME
Message-ID: <CAF950WJ0BtwTFJxqKpz04Y+TxNGp8SormHiHzitntjN7TNfP5w@mail.gmail.com>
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
X-CRM114-CacheID: sfid-20261210_040029_064813_ACBCC159 
X-CRM114-Status: GOOD (  15.17  )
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

A command line parameter exists, I'm trying to avoid the associated reboot.


>
> We won't hack around kho problems in core-mm.

I'm trying to have initialization return a handle so teardown can just undo=
 it.

>
> --
> Cheers,
>
> David

